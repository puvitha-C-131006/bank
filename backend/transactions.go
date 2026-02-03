package main

import "github.com/gin-gonic/gin"

func GetTransactions(c *gin.Context) {
	c.JSON(200, gin.H{"msg": "Transactions API coming soon"})
}