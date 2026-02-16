package com.example.domain.giftshop.dto

data class GiftShopResponse(
    val deadline: String,
    val icon: String?,
    val id: String,
    val libelle: String,
    val point: Int,
    val quantity: String
)