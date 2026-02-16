package com.example.synapse.ui.presentation.fragments.goals.manager.adapters

import android.content.Context
import android.graphics.Color
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import androidx.constraintlayout.widget.ConstraintLayout
import androidx.recyclerview.widget.RecyclerView
import com.example.synapse.R
import com.example.synapse.ui.presentation.fragments.goals.collaborateur.adapters.TasksItem
import com.example.synapse.ui.presentation.fragments.goals.common.listeners.TasksItemListener
import com.google.android.material.button.MaterialButton
import com.google.android.material.card.MaterialCardView
import dagger.hilt.android.qualifiers.ActivityContext
import javax.inject.Inject


class ManagerTasksAdapter @Inject constructor(@ActivityContext var context: Context) :
    RecyclerView.Adapter<ManagerTasksViewHolder>() {
    private val list = ArrayList<TasksItem>()
    private var taskitemListener: TasksItemListener? = null

    fun setOnClickListener(onClickListener: TasksItemListener) {
        this.taskitemListener = onClickListener
    }

    fun setData(items: ArrayList<TasksItem>) {
        list.clear()
        list.addAll(items)
        notifyItemInserted(0)
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): ManagerTasksViewHolder {
        val view =
            LayoutInflater.from(parent.context)
                .inflate(R.layout.item_tasks_for_goals_manager, parent, false)
        return ManagerTasksViewHolder(view)
    }

    override fun onBindViewHolder(holder: ManagerTasksViewHolder, position: Int) {
        val item = list[position]
        holder.textFilter.text = item.description
        if (item.done!!) {
            setColorsForSelectedState(holder)
        } else {
            setColorsForUnSelectedState(holder)
        }
        holder.buttonDone.setOnClickListener {
            //    taskitemListener?.clickonTask(position)
            //  list[position].isSelected = !list[position].isSelected
            //    notifyDataSetChanged()
        }
    }

    private fun setColorsForSelectedState(holder: ManagerTasksViewHolder) {
        holder.textFilter.setTextColor(Color.parseColor("#FFFFFF"))
        holder.background.setBackgroundColor(Color.parseColor("#8041C5C5"))
        holder.buttonDone.setBackgroundColor(Color.parseColor("#FFFFFF"))
        holder.buttonDone.setTextColor(Color.parseColor("#8041C5C5"))
        holder.buttonDone.text = context.getString(R.string.cancel)
    }

    private fun setColorsForUnSelectedState(holder: ManagerTasksViewHolder) {
        holder.textFilter.setTextColor(Color.parseColor("#BDBDBD"))
        holder.background.setBackgroundColor(Color.parseColor("#FFFFFF"))
        holder.buttonDone.setBackgroundColor(Color.parseColor("#135DDF"))
        holder.buttonDone.setTextColor(Color.parseColor("#FFFFFF"))
        holder.buttonDone.text = context.getString(R.string.done)

    }

    override fun getItemCount(): Int {
        return list.size
    }
}

class ManagerTasksViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
    val textFilter: TextView = itemView.findViewById(R.id.textDescription)
    val background: ConstraintLayout = itemView.findViewById(R.id.card_task_constraint)
    val buttonDone: MaterialButton = itemView.findViewById(R.id.bouton_done)

    val card: MaterialCardView = itemView.findViewById(R.id.card_task)
}
