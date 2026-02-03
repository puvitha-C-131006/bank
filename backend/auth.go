package main

import (
	"net/http"
	"strings"

	"github.com/gin-gonic/gin"
)

// DEMO login (username: admin, password: 1234)
func Login(c *gin.Context) {

	var body struct {
		Username string `json:"username"`
		Password string `json:"password"`
	}

	if err := c.BindJSON(&body); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "invalid request"})
		return
	}

	if body.Username != "admin" || body.Password != "1234" {
		c.JSON(http.StatusUnauthorized, gin.H{"error": "invalid credentials"})
		return
	}

	// user_id = 1 (demo)
	token := generateJWT(1)

	c.JSON(http.StatusOK, gin.H{
		"access_token": token,
	})
}

// LOGOUT
func Logout(c *gin.Context) {

	authHeader := c.GetHeader("Authorization")
	if authHeader == "" {
		c.JSON(http.StatusBadRequest, gin.H{"error": "token required"})
		return
	}

	tokenStr := strings.TrimPrefix(authHeader, "Bearer ")

	// Blacklist token
	tokenBlacklist[tokenStr] = true

	c.JSON(http.StatusOK, gin.H{
		"message": "logged out successfully",
	})
}