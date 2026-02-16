package com.example.synapse.ui.presentation.fragments.comments

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.domain.recognition.model.dto.Comment
import com.example.synapse.R
import com.example.synapse.ui.presentation.application.SynapseApplication
import com.example.synapse.ui.presentation.fragments.home.adapters.lisneters.CommentRecognitionListener
import com.example.synapse.ui.presentation.fragments.home.adapters.lisneters.LikeRecognitionListener
import com.example.synapse.ui.presentation.utils.DateUtility
import com.google.android.material.textview.MaterialTextView
import javax.inject.Inject

class CommentsAdapter @Inject constructor() : RecyclerView.Adapter<CommentsViewHolder>() {
    private val items = ArrayList<Comment>()
    private var likeRecognitionListener: LikeRecognitionListener? = null
    private var commentRecognitionListener: CommentRecognitionListener? = null

    fun setOnClickListener(onClickListener: LikeRecognitionListener) {
        this.likeRecognitionListener = onClickListener
    }

    fun setData(list: List<Comment>) {
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): CommentsViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_comment, parent, false)
        return CommentsViewHolder(view)
    }

    override fun onBindViewHolder(holder: CommentsViewHolder, position: Int) {
        val item = items[position]
        holder.comment.text = item.comment
        if (!item.date.isNullOrEmpty()){
            holder.date.text = DateUtility.getTimeAgoNotification(
                holder.itemView.context,
                item.date?.substringBefore(".")

            )
        }else{
            holder.date.text = holder.date.context.getString(R.string.now)
        }

        Glide.with(holder.icon.context)
            .asDrawable()
            .placeholder(R.drawable.ic_icon_profil)
            .load(item.pictureUrl)
            .into(holder.icon)

        val displayName = "${item.prenom} ${item.nom}"
        holder.nomUser.text = displayName
    }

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

class CommentsViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {
    val points = itemview.findViewById<MaterialTextView>(R.id.points)
    val date = itemview.findViewById<MaterialTextView>(R.id.date)
    val comment = itemview.findViewById<MaterialTextView>(R.id.comment)
    val nomUser = itemview.findViewById<MaterialTextView>(R.id.nomUser)
    val icon = itemview.findViewById<ImageView>(R.id.imageView2)
}
