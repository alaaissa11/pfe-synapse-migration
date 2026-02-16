package com.example.synapse.ui.presentation.fragments.recognition

import android.content.Context
import android.graphics.Color
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.constraintlayout.widget.ConstraintLayout
import androidx.core.content.ContextCompat
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.synapse.R
import com.example.synapse.ui.presentation.fragments.recognition.listeners.PeerItemListener
import com.example.synapse.ui.presentation.fragments.recognition.listeners.PeerProfileItemListener
import com.google.android.material.button.MaterialButton
import com.google.android.material.imageview.ShapeableImageView
import com.google.android.material.textview.MaterialTextView
import dagger.hilt.android.qualifiers.ActivityContext
import javax.inject.Inject

class PeersAdapter @Inject constructor(@ActivityContext var context: Context) : RecyclerView.Adapter<PeersViewHolder>() {
    private val items = ArrayList<Peer>()
    private var peerItemListener: PeerItemListener? = null
    private var profileItemListener: PeerProfileItemListener? = null

    fun setOnClickListener(onClickListener: PeerItemListener) {
        this.peerItemListener = onClickListener
    }

    fun setOnProfileClickListener(onClickListener: PeerProfileItemListener){
        this.profileItemListener = onClickListener
    }

    fun setData(list: List<Peer>) {
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }

    fun getData(): ArrayList<Peer> {
        return items
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): PeersViewHolder {
        val view =
            LayoutInflater.from(parent.context).inflate(R.layout.item_list_of_peers, parent, false)
        return PeersViewHolder(view)
    }

    override fun onBindViewHolder(holder: PeersViewHolder, position: Int) {
        val item = items[position]
        holder.peername.text = "${item?.prenom} ${item?.nom}"
        holder.mail.text = item.email

        Glide.with(holder.itemView.context)
            .load(item.profilePicture)
            .placeholder(R.drawable.ic_placeholder)
            .error(R.drawable.ic_launcher_foreground)
            .into(holder.image)

        holder.card_peer.setOnClickListener {
            peerItemListener?.onPeerClicked(item)
            item.IsSelected = !item.IsSelected
            notifyItemChanged(position)
        }
        holder.profil.setOnClickListener {
            profileItemListener?.clickOnProfile(position)
        }

        changeBackgroundColorForTask(holder, item.IsSelected)
    }

    fun changeBackgroundColorForTask(holder: PeersViewHolder, isSelected : Boolean) {

        if(isSelected){
            holder.card_peer.setBackgroundColor(Color.parseColor("#FFE16A"))
            holder.mail.setTextColor(Color.parseColor("#000000"))
        }else{
            holder.card_peer.setBackgroundColor(Color.WHITE)
            holder.mail.setTextColor(ContextCompat.getColor(context, R.color.grey_500))
        }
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

class PeersViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {
    val peername = itemview.findViewById<MaterialTextView>(R.id.peername2222)
    val mail = itemview.findViewById<MaterialTextView>(R.id.mailwqa)
    val profil = itemview.findViewById<MaterialButton>(R.id.bouton_profil)
    val card_peer = itemview.findViewById<ConstraintLayout>(R.id.card_peer_constraint22)
    val image = itemview.findViewById<ShapeableImageView>(R.id.imageViewProfil)

}
