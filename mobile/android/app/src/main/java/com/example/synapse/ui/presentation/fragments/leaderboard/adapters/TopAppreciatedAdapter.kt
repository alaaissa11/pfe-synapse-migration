package com.example.synapse.ui.presentation.fragments.leaderboard.adapters

import android.content.Context
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.domain.leaderboard.dto.LeaderboardResponseItem
import com.example.synapse.R
import com.google.android.material.imageview.ShapeableImageView
import com.google.android.material.textview.MaterialTextView
import dagger.hilt.android.qualifiers.ActivityContext
import javax.inject.Inject

class TopAppreciatedAdapter @Inject constructor(@ActivityContext var context: Context) :
    RecyclerView.Adapter<TopAppreciatedViewHolder>() {
    private val items = ArrayList<LeaderboardResponseItem>()
    fun setData(list: List<LeaderboardResponseItem>) {
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): TopAppreciatedViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_top_appreciated, parent, false)
        return TopAppreciatedViewHolder(view)
    }

    override fun onBindViewHolder(holder: TopAppreciatedViewHolder, position: Int) {
        val item = items[position]
        if (position == 0) {
            holder.position.setBackgroundResource(R.drawable.ic_crown_yellow)
        } else {
            holder.position.text = "${position + 1}"
        }
        val displayName = "${item.user?.prenom} ${item.user?.nom}"
        val nbrPoint = item.numberPoint ?: 0
        holder.title.text = displayName
        holder.text.text = context.getString(R.string.points_number, nbrPoint)

        Glide.with(holder.image.context)
            .asDrawable()
            .placeholder(R.drawable.ic_icon_profil)
            .load(item.user?.photoProfile)
            .into(holder.image)
    }

    fun getParcelle(position: Int) = items[position]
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

class TopAppreciatedViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {
    val title = itemview.findViewById<MaterialTextView>(R.id.peername)
    val text = itemview.findViewById<MaterialTextView>(R.id.points)
    val position = itemview.findViewById<MaterialTextView>(R.id.position)
    val image = itemview.findViewById<ShapeableImageView>(R.id.imageViewProfilazer)

}
