package com.example.synapse.ui.presentation.fragments.giftshop.adapters

import android.os.Build
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ProgressBar
import androidx.annotation.RequiresApi
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.domain.giftshop.dto.GiftShopResponse
import com.example.synapse.R
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.giftshop.listeners.GiftShopListener
import com.example.synapse.ui.presentation.utils.DateUtility
import com.google.android.material.button.MaterialButton
import com.google.android.material.card.MaterialCardView
import com.google.android.material.imageview.ShapeableImageView
import com.google.android.material.textview.MaterialTextView
import timber.log.Timber
import javax.inject.Inject

class GiftShopAdapter @Inject constructor() : RecyclerView.Adapter<GiftShopViewHolder>() {
    private val items = ArrayList<GiftShopResponse>()
    private var giftItemListener: GiftShopListener? = null


    fun setOnClickListener(onClickListener: GiftShopListener) {
        this.giftItemListener = onClickListener
    }

    fun setData(list: List<GiftShopResponse>) {
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): GiftShopViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_giftshop, parent, false)
        return GiftShopViewHolder(view)
    }
    private var userPoints: Int = 0

    fun setUserPoints(points: Int) {
        userPoints = points
        notifyDataSetChanged()
    }
    @RequiresApi(Build.VERSION_CODES.M)
    override fun onBindViewHolder(holder: GiftShopViewHolder, position: Int) {
        val item = items[position]
        holder.boutique.text = item.libelle
        //holder.nom.text = item.name
        Timber.tag("deadline").e(item.toString())
        holder.quantite.text = item.quantity
        holder.jour.text = DateUtility.getTimeLeftNotification(
            holder.itemView.context,
            item.deadline
        )
        item.icon.let { url->
            if (!url.isNullOrEmpty()){
                holder.icon.let { ic ->

                }
            }
        }
        Glide.with(holder.icon.context)
            .asDrawable()
            .placeholder(R.drawable.ic_placeholder)
            .load(item.icon)
            .into(holder.icon)

        holder.progress.max = item.point
        holder.progress.progress = SynapseApplication.sumPoints
        holder.nbrPoints.text = "${SynapseApplication.sumPoints} / ${item.point}"
        if (userPoints > item.point) {
            holder.redeem.isEnabled = true
            holder.redeem.setBackgroundColor(holder.itemView.context.getColor(R.color.main_secondary))
            holder.redeem.setOnClickListener {
                giftItemListener?.clickonGiftShop(position)
            }
        } else {
            holder.redeem.isEnabled = false
            holder.redeem.setBackgroundColor(holder.itemView.context.getColor(R.color.grey_600))
            holder.redeem.setOnClickListener(null)
        }


    }

    fun getGift(position: Int) = items[position]
    override fun getItemCount(): Int {
        return items.size
    }

    fun deleteItem(index: Int) {
        if ((items.isNotEmpty()) && (index <= items.size - 1)) {
            items.removeAt(index)
            notifyDataSetChanged()
        }
    }
}

class GiftShopViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {
    val boutique = itemview.findViewById<MaterialTextView>(R.id.boutique)
    val nom = itemview.findViewById<MaterialTextView>(R.id.nom)
    val quantite = itemview.findViewById<MaterialTextView>(R.id.quantite)
    val jour = itemview.findViewById<MaterialTextView>(R.id.jour)
    val card = itemview.findViewById<MaterialCardView>(R.id.card_gift)
    val progress = itemview.findViewById<ProgressBar>(R.id.progress)
    val redeem = itemview.findViewById<MaterialButton>(R.id.bouton_profil)
    val nbrPoints = itemview.findViewById<MaterialTextView>(R.id.textnbrTasks)
    val icon = itemview.findViewById<ShapeableImageView>(R.id.imageViewProfilwxc)

}
