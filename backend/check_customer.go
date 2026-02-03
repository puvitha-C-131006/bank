package main

import (
	"database/sql"
	"net/http"

	"github.com/gin-gonic/gin"
)

func CheckCustomer(c *gin.Context) {
	mobile := c.Query("mobile")

	// 1️⃣ Validate input
	if mobile == "" {
		c.JSON(http.StatusBadRequest, gin.H{
			"message": "mobile number is required",
		})
		return
	}

	var id int
	var name string

	// 2️⃣ Query customers table
	err := DB.QueryRow(
		`SELECT id, name FROM customers WHERE mobile = $1`,
		mobile,
	).Scan(&id, &name)

	// 3️⃣ Customer not found
	if err == sql.ErrNoRows {
		c.JSON(http.StatusNotFound, gin.H{
			"exists": false,
			"message": "Customer not found",
		})
		return
	}

	// 4️⃣ Other DB error
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{
			"error": err.Error(),
		})
		return
	}

	// 5️⃣ Customer exists
	c.JSON(http.StatusOK, gin.H{
		"exists": true,
		"customer": gin.H{
			"id":     id,
			"name":   name,
			"mobile": mobile,
		},
	})
}