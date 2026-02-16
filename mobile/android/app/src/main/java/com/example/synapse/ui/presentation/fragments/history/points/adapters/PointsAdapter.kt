package com.example.synapse.ui.presentation.fragments.history.points.adapters

import android.content.Context
import android.graphics.Color
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import androidx.recyclerview.widget.RecyclerView
import com.example.domain.points.History
import com.example.synapse.R
import com.google.android.material.textview.MaterialTextView
import dagger.hilt.android.qualifiers.ActivityContext
import javax.inject.Inject

class PointsAdapter @Inject constructor(@ActivityContext val context: Context) : RecyclerView.Adapter<PointsViewHolder>() {

    private val items = ArrayList<History>()
    fun setData(list: List<History>) {
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): PointsViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_history, parent, false)
        return PointsViewHolder(view)
    }

    override fun onBindViewHolder(holder: PointsViewHolder, position: Int) {
        val item = items[position]
        val pointNbr = item.pointsNumber.toString().toIntOrNull() ?: 0
        holder.date.text = item.createdDate?.substringBefore("T")

        val nom = item.collaborateur?.nom
        val prenom = item.collaborateur?.prenom
        if (item.isReceveid == true) {
            holder.title.text = context.getString(R.string.point_recieved)
            holder.text.text = context.getString(R.string.point_recieved_from, prenom, nom)
            holder.title.setTextColor(Color.parseColor("#02B2B2"))
            holder.points.setTextColor(Color.parseColor("#02B2B2"))
            holder.points.text = "+"+context.getString(R.string.points_number, pointNbr)
            holder.icon.setImageDrawable(holder.itemView.context.getDrawable(R.drawable.ic_outline_stars_24))
        } else {
            holder.title.text = context.getString(R.string.point_sent)
            holder.text.text = context.getString(R.string.point_sent_to, prenom, nom)
            holder.title.setTextColor(Color.parseColor("#135DDF"))
            holder.points.setTextColor(Color.parseColor("#135DDF"))
            holder.points.text = context.getString(R.string.points_number, pointNbr)
            holder.icon.setImageDrawable(holder.itemView.context.getDrawable(R.drawable.ic_outline_stars_24_blue))
        }
    }

    override fun getItemCount(): Int {
        return items.size
    }

}

class PointsViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
    val title = itemView.findViewById<MaterialTextView>(R.id.title)
    val text = itemView.findViewById<MaterialTextView>(R.id.text)
    val icon = itemView.findViewById<ImageView>(R.id.icons)
    val points = itemView.findViewById<MaterialTextView>(R.id.tv_points_number)
    val date = itemView.findViewById<MaterialTextView>(R.id.date)

}
