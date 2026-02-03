package main

import (
	"net/http"

	"github.com/gin-gonic/gin"
)

func AccountDetails(c *gin.Context) {

	userID, exists := c.Get("user_id")
	if !exists {
		c.JSON(http.StatusUnauthorized, gin.H{
			"error": "Unauthorized",
		})
		return
	}

	var (
		accountNumber string
		accountType   string
		balance       float64
		customerName  string
	)

	err := DB.QueryRow(`
		SELECT 
			a.account_number,
			a.account_type,
			a.balance,
			cp.full_name
		FROM accounts a
		JOIN customer_profile cp ON cp.id = a.cus_id
		WHERE a.cus_id = $1
	`, userID).Scan(&accountNumber, &accountType, &balance, &customerName)

	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{
			"error": err.Error(),
		})
		return
	}

	c.JSON(http.StatusOK, gin.H{
		"account_number": accountNumber,
		"account_type":   accountType,
		"balance":        balance,
		"customer_name":  customerName,
	})
}