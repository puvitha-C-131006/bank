package main

import (
	"net/http"

	"github.com/gin-gonic/gin"
)

func ProfileHeader(c *gin.Context) {

	userID, exists := c.Get("user_id")
	if !exists {
		c.JSON(http.StatusUnauthorized, gin.H{"error": "Unauthorized"})
		return
	}

	var (
		fullName string
		mobile   string
	)

	err := DB.QueryRow(`
		SELECT full_name, mobile
		FROM customer_profile
		WHERE id = $1
	`, userID).Scan(&fullName, &mobile)

	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	c.JSON(http.StatusOK, gin.H{
		"full_name": fullName,
		"mobile":    mobile,
	})
}