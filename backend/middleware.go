package main

import (
	"net/http"
	"strings"
	"time"

	"github.com/gin-gonic/gin"
	"github.com/golang-jwt/jwt/v5"
)

var jwtKey = []byte("my_secret_key")

// In-memory blacklist for logout
var tokenBlacklist = make(map[string]bool)

func AuthMiddleware() gin.HandlerFunc {
	return func(c *gin.Context) {

		authHeader := c.GetHeader("Authorization")
		if authHeader == "" {
			c.JSON(http.StatusUnauthorized, gin.H{"error": "token required"})
			c.Abort()
			return
		}

		tokenStr := strings.TrimPrefix(authHeader, "Bearer ")

		// ❌ Block logged-out tokens
		if tokenBlacklist[tokenStr] {
			c.JSON(http.StatusUnauthorized, gin.H{"error": "token logged out"})
			c.Abort()
			return
		}

		claims := jwt.MapClaims{}
		token, err := jwt.ParseWithClaims(tokenStr, claims, func(token *jwt.Token) (interface{}, error) {
			return jwtKey, nil
		})

		if err != nil || !token.Valid {
			c.JSON(http.StatusUnauthorized, gin.H{"error": "invalid or expired token"})
			c.Abort()
			return
		}

		userID := int(claims["user_id"].(float64))

		// 🔁 ALWAYS generate new 30s token
		newToken := generateJWT(userID)

		// Send new token in response header
		c.Header("X-New-Token", newToken)

		c.Set("user_id", userID)
		c.Next()
	}
}

func generateJWT(userID int) string {
	token := jwt.NewWithClaims(jwt.SigningMethodHS256, jwt.MapClaims{
		"user_id": userID,
		"exp":     time.Now().Add(30 * time.Second).Unix(),
	})

	tokenString, _ := token.SignedString(jwtKey)
	return tokenString
}