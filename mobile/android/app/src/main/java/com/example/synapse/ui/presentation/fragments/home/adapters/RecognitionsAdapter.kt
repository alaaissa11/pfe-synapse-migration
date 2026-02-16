package com.example.synapse.ui.presentation.fragments.home.adapters

import android.content.Context
import android.view.LayoutInflater
import android.view.View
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
import com.example.synapse.ui.presentation.fragments.recognition.listeners.RecognitionImageListener
import com.example.synapse.ui.presentation.fragments.recognition.listeners.RecognitionLikesItemListener
import com.example.synapse.ui.presentation.utils.DateUtility
import com.google.android.material.imageview.ShapeableImageView
import com.google.android.material.textview.MaterialTextView
import dagger.hilt.android.qualifiers.ActivityContext
import timber.log.Timber
import javax.inject.Inject

class RecognitionsAdapter @Inject constructor(@ActivityContext var context: Context) : RecyclerView.Adapter<RecognitionViewHolder>() {
    private val items = ArrayList<Recognition>()
    private var likeRecognitionListener: LikeRecognitionListener? = null
    private var commentRecognitionListener: CommentRecognitionListener? = null
    private var mRecognitionImageListener: RecognitionImageListener? = null
    private var recognitionLikesItemListener: RecognitionLikesItemListener? = null

    fun setOnClickListener(onClickListener: LikeRecognitionListener) {
        this.likeRecognitionListener = onClickListener
    }

    fun setOnLikesClickListener(onClickListener: RecognitionLikesItemListener){
        this.recognitionLikesItemListener = onClickListener
    }

    fun setOnCommentClickListener(onClickListener: CommentRecognitionListener) {
        this.commentRecognitionListener = onClickListener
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

        Timber.tag("numberofLikes").e(numberOfLikes.toString())
        Timber.tag("numberofLikes").e(item.id)

        // Texte des noms
        val recipient = item.recepiants?.firstOrNull()
        val sender = item.sender

        holder.nomuser.text = "${recipient?.prenom.orEmpty()} ${recipient?.nom.orEmpty()}"
        holder.userPrenom.text = sender?.prenom.orEmpty()
        holder.userNom.text = sender?.nom.orEmpty()

        // Autres champs texte
        holder.typeRecognition.text = item.recognitionType?.libelle.orEmpty()
        holder.comments.text = context.getString(R.string.nbr_comments, item.comments?.size ?: 0)
        holder.likes.text = context.getString(R.string.nbr_likes, numberOfLikes)
        holder.date.text = DateUtility.getTimeAgoRecognition(
            context,
            item.dateCreation?.substringBefore(".")
        )

        val baseUrl = "http://192.168.1.20:42900/files/USERS/"

        // Image destinataire (recipient)
        val recipientImageUrl: String? = when {
            !recipient?.urlPhotoProfile.isNullOrBlank() -> recipient?.urlPhotoProfile
            !recipient?.userId.isNullOrBlank() -> "$baseUrl${recipient?.userId}.jpeg"
            else -> null
        }

        Glide.with(holder.receiverPic.context)
            .load(recipientImageUrl)
            .placeholder(R.drawable.ic_icon_profil)
            .error(R.drawable.ic_icon_profil)
            .circleCrop()
            .into(holder.receiverPic)

        // Texte photos et points
        holder.photos.text = context.getString(R.string.nbr_photos, item.urlFiles?.size ?: 0)
        val recipientsSize = item.recepiants?.size ?: 0
        if (recipientsSize > 1) {
            holder.points.text = context.getString(R.string.point_nbr_received_plurals, item.pointNumber)
            holder.others.text = context.getString(R.string.nbr_others, recipientsSize - 1)
            holder.number.text = "+${recipientsSize - 1}"
            holder.number.visibility = View.VISIBLE
        } else {
            holder.points.text = context.getString(R.string.point_nbr_received, item.pointNumber)
            holder.others.text = ""
            holder.number.text = ""
            holder.number.visibility = View.GONE
        }

        // Image expéditeur (sender)
        val senderImageUrl: String? = when {
            !sender?.urlPhotoProfile.isNullOrBlank() -> sender?.urlPhotoProfile
            !sender?.userId.isNullOrBlank() -> "$baseUrl${sender?.userId}.jpeg"
            else -> null
        }

        Glide.with(holder.senderPic.context)
            .load(senderImageUrl)
            .placeholder(R.drawable.ic_icon_profil)
            .error(R.drawable.ic_icon_profil)
            .circleCrop()
            .into(holder.senderPic)

        // Gestion du bouton Like
        if (item.isLiked == true) {
            holder.like.setImageDrawable(
                AppCompatResources.getDrawable(holder.itemView.context, R.drawable.ic_like_red)
            )
            holder.like.setOnClickListener(null)
        } else {
            holder.like.setImageDrawable(
                AppCompatResources.getDrawable(holder.itemView.context, R.drawable.ic_like_grey)
            )
            holder.like.setOnClickListener {
                likeRecognitionListener?.clickOnlikeRecognition(position)
            }
        }

        // Clics sur commentaires
        holder.comment.setOnClickListener {
            commentRecognitionListener?.clickOnComment(position)
        }
        holder.comments.setOnClickListener {
            commentRecognitionListener?.clickOnComment(position)
        }

        // Clics sur nombre de likes
        holder.likes.setOnClickListener {
            recognitionLikesItemListener?.clickOnLikes(position)
        }

        // Clic sur photos
        if (!item.urlFiles.isNullOrEmpty()) {
            holder.photos.setOnClickListener {
                mRecognitionImageListener?.clickOnImage(position)
            }
        } else {
            holder.photos.setOnClickListener(null)
        }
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