package com.example.synapse.ui.presentation.fragments.home.adapters

import android.content.Context
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.ProgressBar
import androidx.recyclerview.widget.RecyclerView
import com.example.domain.objectives.model.Objective
import com.example.synapse.R
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.ObjectivesEmployeesForManagerListener
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.ObjectivesListener
import com.google.android.material.card.MaterialCardView
import com.google.android.material.textview.MaterialTextView
import dagger.hilt.android.qualifiers.ActivityContext
import timber.log.Timber
import javax.inject.Inject

class ObjectivesAdapter @Inject constructor(@ActivityContext val context : Context) : RecyclerView.Adapter<ObjectivesViewHolder>() {
    private val items = ArrayList<Objective>()
    private var objectivesListener: ObjectivesListener? = null
    private var objectivesEMployeesForManagerListener: ObjectivesEmployeesForManagerListener? = null


    fun setData(list: List<Objective>) {
        items.clear()
        items.addAll(list)
        notifyItemInserted(0)
    }

    fun setOnClickListener(onClickListener: ObjectivesListener) {
        this.objectivesListener = onClickListener
    }

    fun setOnClickEmployeeListener(onClickListener: ObjectivesEmployeesForManagerListener) {
        this.objectivesEMployeesForManagerListener = onClickListener
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): ObjectivesViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_objectives_in_home, parent, false)
        return ObjectivesViewHolder(view)
    }

    override fun onBindViewHolder(holder: ObjectivesViewHolder, position: Int) {
        val item = items[position]
        val name = "${item.userSender?.prenom} ${item.userSender?.nom}"
        val manager = context.getString(R.string.by, name)
        holder.manager.text = manager
        holder.objectif.text = item.nom
        holder.date.text = item.deadLine
        holder.etat.text = item.description
        val nbrTask =  "${item.nbrTasksDone.toString()} / ${item.nbrTotaltasks.toString()}"
        holder.txtNbrTasks.text =nbrTask

        holder.card.setOnClickListener {
            objectivesListener?.clickonObjective(position)
            Timber.tag("selected_objective").e(item.nom)
        }
        /*holder.progressbar.setBackgroundColor(
            holder.itemView.resources.getColor(R.color.progress_bar_blue)
        )*/
        Timber.tag("percentagetasksDone").e(item.percentagetasksDone.toString())
        holder.progressbar.max = item.nbrTotaltasks!!
        holder.progressbar.progress = item.nbrTasksDone!!
        /*item.percentagetasksDone?.let {
            holder.progressbar.progress = it.toInt() * 100
        }*/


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

class ObjectivesViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {
    val manager = itemview.findViewById<MaterialTextView>(R.id.manager)
    val objectif = itemview.findViewById<MaterialTextView>(R.id.objectif)
    val etat = itemview.findViewById<MaterialTextView>(R.id.etat)
    val progressbar = itemview.findViewById<ProgressBar>(R.id.collecte_progress)
    val card = itemview.findViewById<MaterialCardView>(R.id.card_objectiv)
    val txtNbrTasks = itemview.findViewById<MaterialTextView>(R.id.textnbrTasks)
    val date = itemview.findViewById<MaterialTextView>(R.id.textView24)


}