package com.example.synapse.ui.presentation.fragments.goals.manager.adapters

import android.content.Context
import android.view.LayoutInflater
import android.view.View
import android.view.View.GONE
import android.view.View.VISIBLE
import android.view.ViewGroup
import android.widget.TextView
import androidx.appcompat.widget.AppCompatImageView
import androidx.recyclerview.widget.RecyclerView
import com.example.domain.objectives.model.Objective
import com.example.synapse.R
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.TasksItemListener
import com.example.synapse.ui.presentation.fragments.home.adapters.Objectives
import com.google.android.material.button.MaterialButton
import com.google.android.material.card.MaterialCardView
import dagger.hilt.android.qualifiers.ActivityContext
import javax.inject.Inject

class EmployeesAdapter @Inject constructor(@ActivityContext val context : Context) :
    RecyclerView.Adapter<TasksViewHolder>() {
    private val list = ArrayList<Objective>()
    private val listDistinct = ArrayList<HeaderItem>()

    private var taskitemListener: TasksItemListener? = null

    fun setOnClickListener(onClickListener: TasksItemListener) {
        this.taskitemListener = onClickListener
    }

    fun setData(items: ArrayList<Objective>) {
        // We need two lists : the first list has to be distinct by the recipient id so we can display the list grouped by
        // the recipient without using a map in the adapter
        listDistinct.clear()
        list.clear()
        listDistinct.addAll(items.distinctBy {
            it.userRec?.id
        }.map {
            HeaderItem(false, it)
        })
        list.addAll(items)
        notifyItemInserted(0)
    }

    fun getData(): ArrayList<HeaderItem> {
        return listDistinct
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): TasksViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_team_member, parent, false)
        return TasksViewHolder(view)
    }

    override fun onBindViewHolder(holder: TasksViewHolder, position: Int) {
        val item = listDistinct[position]
        val objective = item.objective
        val objectivesAdapter = EmployeeObjectivesAdapter(context)
//        objectivesAdapter.setData(item.list)

        holder.textNom.text = "${objective.userRec?.prenom} ${objective.userRec?.nom}"
        holder.textFunction.text = objective.userRec?.function

        setAdapterForRecycler(
            objective.userRec?.id,
            objectivesAdapter,
            holder.objectivesRecycler,
            list
        )

        if(item.isExpended){
            holder.buttonMore.setImageResource(R.drawable.ic_arrow_up_blue_clear)
            holder.objectivesRecycler.visibility = VISIBLE
        }else{
            holder.buttonMore.setImageResource(R.drawable.ic_arrow_blue_clear)
            holder.objectivesRecycler.visibility = GONE
        }

        holder.card.setOnClickListener {
            if(item.isExpended){
                holder.buttonMore.setImageResource(R.drawable.ic_arrow_blue_clear)
                holder.objectivesRecycler.visibility = GONE
                item.isExpended = false
            }else{
                holder.buttonMore.setImageResource(R.drawable.ic_arrow_up_blue_clear)
                holder.objectivesRecycler.visibility = VISIBLE
                item.isExpended = true
            }
        }
    }

    private fun setAdapterForRecycler(
        reciepentId: String?,
        objectivesAdapter: EmployeeObjectivesAdapter,
        recyclerView: RecyclerView,
        items: List<Objective>
    ) {

        objectivesAdapter.setData(items.filter {
            it.userRec?.id == reciepentId
        })
        objectivesAdapter.notifyItemInserted(0)
        recyclerView.apply {
            adapter = objectivesAdapter
        }
    }

    override fun getItemCount(): Int {
        return listDistinct.size
    }
}

class TasksViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
    val textNom: TextView = itemView.findViewById(R.id.textnom)
    val textFunction: TextView = itemView.findViewById(R.id.textFunction)
    val objectivesRecycler: RecyclerView = itemView.findViewById(R.id.recyclerView_objectives)
    val buttonMore: AppCompatImageView = itemView.findViewById(R.id.bouton_more)

    val card = itemView.findViewById<MaterialCardView>(R.id.card_task)
}

data class EmployeeItem(
    var isSelected: Boolean? = false,
    var function: String? = null,
    var nom: String? = null,
    var list: List<Objectives>? = null
)

data class HeaderItem(
    var isExpended: Boolean = false,
    var objective: Objective
)
