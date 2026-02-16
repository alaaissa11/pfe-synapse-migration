package com.example.synapse.ui.presentation.fragments.recognition.adapters

import android.content.Context
import android.view.LayoutInflater
import android.view.View
import android.view.View.GONE
import android.view.View.VISIBLE
import android.view.ViewGroup
import android.widget.ImageButton
import android.widget.ImageView
import androidx.appcompat.content.res.AppCompatResources
import androidx.recyclerview.widget.RecyclerView
import com.bumptech.glide.Glide
import com.example.domain.recognition.model.Recognition
import com.example.synapse.R
import com.example.synapse.ui.presentation.fragments.home.adapters.lisneters.CommentRecognitionListener
import com.example.synapse.ui.presentation.fragments.home.adapters.lisneters.LikeRecognitionListener
import com.example.synapse.ui.presentation.fragments.recognition.listeners.OtherRecepiantsItemListener
import com.example.synapse.ui.presentation.fragments.recognition.listeners.RecognitionImageListener
import com.example.synapse.ui.presentation.fragments.recognition.listeners.RecognitionLikesItemListener
import com.example.synapse.ui.presentation.utils.DateUtility
import com.google.android.material.imageview.ShapeableImageView
import com.google.android.material.textview.MaterialTextView
import dagger.hilt.android.qualifiers.ActivityContext
import javax.inject.Inject


class RecognitionFeedAdapter @Inject constructor(@ActivityContext var context: Context) : RecyclerView.Adapter<RecognitionViewHolder>() {
    private val items = ArrayList<Recognition>()
    private var likeRecognitionListener: LikeRecognitionListener? = null
    private var commentRecognitionListener: CommentRecognitionListener? = null
    private var otherRecepiantsItemListener: OtherRecepiantsItemListener? = null
    private var recognitionLikesItemListener: RecognitionLikesItemListener? = null
    private var mRecognitionImageListener: RecognitionImageListener? = null

    fun setOnClickListener(onClickListener: LikeRecognitionListener) {
        this.likeRecognitionListener = onClickListener
    }

    fun setOnLikesClickListener(onClickListener: RecognitionLikesItemListener){
        this.recognitionLikesItemListener = onClickListener
    }

    fun setOnCommentClickListener(onClickListener: CommentRecognitionListener) {
        this.commentRecognitionListener = onClickListener
    }

    fun setOnOtherClickListener(onClickListener: OtherRecepiantsItemListener){
        this.otherRecepiantsItemListener = onClickListener
    }

    fun setRecognitionImageListener(onClickListener: RecognitionImageListener){
        this.mRecognitionImageListener = onClickListener
    }

    fun setData(list: List<Recognition>) {
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): RecognitionViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_recognitions_in_home, parent, false)
        return RecognitionViewHolder(view)
    }

    override fun onBindViewHolder(holder: RecognitionViewHolder, position: Int) {
        val item = items[position]
        val numberOfLikes = item.nbrLikes
        holder.nomuser.text = "${item.recepiants?.first()?.prenom} ${item.recepiants?.first()?.nom}"
        holder.userPrenom.text = "${item.sender?.prenom}"
        holder.userNom.text = "${item.sender?.nom}"

        holder.typeRecognition.text = item.recognitionType?.libelle
        holder.comments.text = context.getString(R.string.nbr_comments, item.comments?.size)
        holder.likes.text = context.getString(R.string.nbr_likes, numberOfLikes)
        holder.date.text = DateUtility.getTimeAgoRecognition(
            context,
            item.dateCreation?.substringBefore(".")
        )

        Glide.with(holder.receiverPic.context)
            .asDrawable()
            .placeholder(R.drawable.ic_icon_profil)
            .load(item.recepiants?.first()?.urlPhotoProfile)
            .into(holder.receiverPic)


        holder.photos.text = context.getString(R.string.nbr_photos, item.urlFiles?.size?:0)

        val recipientsSize : Int = item.recepiants?.size ?: 0
        if (recipientsSize > 1){
            holder.points.text = context.getString(R.string.point_nbr_received_plurals, item.pointNumber)
            holder.others.text = context.getString(R.string.nbr_others, item.recepiants?.size!! -1)
            holder.number.text = "+${recipientsSize-1}"
            holder.number.visibility = VISIBLE
        }else{
            holder.points.text = context.getString(R.string.point_nbr_received, item.pointNumber)
            holder.others.text = ""
            holder.number.text = ""
            holder.number.visibility = GONE
        }



        holder.number.setOnClickListener {
            otherRecepiantsItemListener?.onClickOther(position)
        }

        Glide.with(holder.senderPic.context)
            .load(item.sender?.urlPhotoProfile)
            .placeholder(R.drawable.ic_icon_profil)
            .into(holder.senderPic)

        if (item.isLiked == true) {
            if (numberOfLikes > 0) {
                setRecognitionIsLiked(holder)
            }else {
                holder.like.setImageDrawable(
                    AppCompatResources.getDrawable(
                        holder.itemView.context,
                        R.drawable.ic_like_grey
                    )
                )
            }

            holder.like.setOnClickListener(null)
        } else {
            holder.like.setImageDrawable(
                AppCompatResources.getDrawable(
                    holder.itemView.context,
                    R.drawable.ic_like_grey
                )
            )

            holder.like.setOnClickListener {
                likeRecognitionListener?.clickOnlikeRecognition(position)
            }
        }

        holder.likes.setOnClickListener {
            recognitionLikesItemListener?.clickOnLikes(position)
        }

        holder.comment.setOnClickListener {
            commentRecognitionListener?.clickOnComment(position)
        }
        holder.comments.setOnClickListener {
            commentRecognitionListener?.clickOnComment(position)
        }

        if(!item.urlFiles.isNullOrEmpty()){
            holder.photos.setOnClickListener {
               mRecognitionImageListener?.clickOnImage(position)
            }
        }else{
            holder.photos.setOnClickListener(null)
        }

    }

    private fun setRecognitionIsLiked(holder: RecognitionViewHolder) {
        holder.like.setImageDrawable(
            AppCompatResources.getDrawable(
                holder.itemView.context,
                R.drawable.ic_like_red
            )
        )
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

class RecognitionViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {
    val nomuser = itemview.findViewById<MaterialTextView>(R.id.nomUser)
    val userPrenom = itemview.findViewById<MaterialTextView>(R.id.senderPrenom)
    val userNom = itemview.findViewById<MaterialTextView>(R.id.senderNom)
    val points = itemview.findViewById<MaterialTextView>(R.id.points)
    val date = itemview.findViewById<MaterialTextView>(R.id.date)
    val like = itemview.findViewById<ImageView>(R.id.like)
    val comment = itemview.findViewById<ImageButton>(R.id.comment)
    val likes = itemview.findViewById<MaterialTextView>(R.id.likes)
    val typeRecognition = itemview.findViewById<MaterialTextView>(R.id.typeRecognition)
    val comments = itemview.findViewById<MaterialTextView>(R.id.comments)
    val senderPic = itemview.findViewById<ShapeableImageView>(R.id.imageView27)
    val receiverPic = itemview.findViewById<ImageView>(R.id.imageView2)
    val photos = itemview.findViewById<MaterialTextView>(R.id.textView2p79)
    val others = itemview.findViewById<MaterialTextView>(R.id.tv_others)
    val number = itemview.findViewById<MaterialTextView>(R.id.tv_peers_number)
}
