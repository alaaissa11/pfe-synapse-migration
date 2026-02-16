package com.example.synapse.ui.presentation.fragments.goals.manager.adapters

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.synapse.R
import com.example.synapse.ui.presentation.fragments.recognition.Peer
import com.example.synapse.ui.presentation.fragments.recognition.listeners.PeerItemListener
import com.google.android.material.card.MaterialCardView
import com.google.android.material.imageview.ShapeableImageView
import com.google.android.material.textview.MaterialTextView
import javax.inject.Inject

class CollaboratorsAdapter @Inject constructor() :
    RecyclerView.Adapter<RecognitionViewHolder>() {
    private val items = ArrayList<Peer>()
    private var peerItemListener: PeerItemListener? = null

    fun setOnClickListener(onClickListener: PeerItemListener) {
        this.peerItemListener = onClickListener
    }

    fun setData(list: List<Peer>) {
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): RecognitionViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_select_collaborator, parent, false)
        return RecognitionViewHolder(view)
    }

    override fun onBindViewHolder(holder: RecognitionViewHolder, position: Int) {
        val item = items[position]
        holder.peername.text = "${item?.prenom} ${item?.nom}"

        if (!item.profilePicture.isNullOrEmpty()) {

        }

        Glide.with(holder.itemView.context)
            .asDrawable()
            .placeholder(R.drawable.ic_icon_profil)
            .load(item.profilePicture)
            .into(holder.image)

        holder.card.setOnClickListener {
            peerItemListener?.onPeerClicked(item)
            items.forEach {
                it.IsSelected = false
            }
            item.IsSelected = true
            notifyDataSetChanged()
        }

        holder.card.isSelected = item.IsSelected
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

class RecognitionViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {
    val peername = itemview.findViewById<MaterialTextView>(R.id.item_select_col_name)
    val image = itemview.findViewById<ShapeableImageView>(R.id.item_select_col_image)
    val card = itemview.findViewById<MaterialCardView>(R.id.item_select_col_container)

}
