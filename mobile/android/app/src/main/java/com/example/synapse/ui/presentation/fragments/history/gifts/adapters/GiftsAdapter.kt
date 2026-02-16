package com.example.synapse.ui.presentation.fragments.history.gifts.adapters

import android.content.Context
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import androidx.recyclerview.widget.RecyclerView
import com.example.domain.giftshop.dto.Gift
import com.example.synapse.R
import com.google.android.material.textview.MaterialTextView
import dagger.hilt.android.qualifiers.ActivityContext
import javax.inject.Inject

class GiftsAdapter @Inject constructor(@ActivityContext val context: Context) : RecyclerView.Adapter<GiftsViewHolder>() {

    private val items = ArrayList<Gift>()
    fun setData(list: List<Gift>) {
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): GiftsViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_history, parent, false)
        return GiftsViewHolder(view)
    }

    override fun onBindViewHolder(holder: GiftsViewHolder, position: Int) {
        val item = items[position]
        holder.title.text = context.getString(R.string.gift_redeemed)
        holder.points.text = context.getString(R.string.points_number, item.nbrePoints)
        holder.text.text = context.getString(R.string.you_have_redeemed, item.gift)
        holder.date.text = item.dateValidation?.substringBefore("T")
        holder.icon.setImageDrawable(context.getDrawable(R.drawable.giftshop))
    }

    override fun getItemCount(): Int {
        return items.size
    }

}

class GiftsViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
    val title = itemView.findViewById<MaterialTextView>(R.id.title)
    val text = itemView.findViewById<MaterialTextView>(R.id.text)
    val icon = itemView.findViewById<ImageView>(R.id.icons)
    val points = itemView.findViewById<MaterialTextView>(R.id.tv_points_number)
    val date = itemView.findViewById<MaterialTextView>(R.id.date)

}
