package com.example.synapse.ui.presentation.fragments.signin.adapters

import android.graphics.Color
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.constraintlayout.widget.ConstraintLayout
import androidx.recyclerview.widget.RecyclerView
import com.example.domain.user.authentification.dto.Company
import com.example.synapse.R
import com.example.synapse.ui.presentation.fragments.signin.listeners.TenantListener
import com.google.android.material.textview.MaterialTextView
import javax.inject.Inject

class TenantAdapter @Inject constructor() : RecyclerView.Adapter<TenantViewHolder>() {
    private val items = ArrayList<Company>()
    private var tenantItemListener: TenantListener? = null
    private var lastSelectedPosition = -1

    fun setOnClickListener(onClickListener: TenantListener) {
        this.tenantItemListener = onClickListener
    }

    fun setData(list: List<Company>) {
        items.clear()
        items.addAll(list)
        notifyDataSetChanged() // Mise à jour complète de la liste
    }

    fun getData(): ArrayList<Company> {
        return items
    }

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): TenantViewHolder {
        val view = LayoutInflater.from(parent.context).inflate(R.layout.item_tenant, parent, false)
        return TenantViewHolder(view)
    }

    override fun onBindViewHolder(holder: TenantViewHolder, position: Int) {
        val item = items[position]
        holder.tenant.text = item.name

        // Vérifie si l'élément est sélectionné
        val isSelected = position == lastSelectedPosition
        changeBackgroundColorForTask(holder, isSelected)

        holder.card.setOnClickListener {
            // Si l'élément sélectionné est déjà celui cliqué, on ne fait rien
            if (position != lastSelectedPosition) {
                tenantItemListener?.clickonTenant(position)

                // Mise à jour de la position sélectionnée
                lastSelectedPosition = position

                // Mise à jour de la vue
                notifyDataSetChanged()
            }
        }
    }

    private fun changeBackgroundColorForTask(holder: TenantViewHolder, isSelected: Boolean) {
        if (isSelected) {
            holder.card.setBackgroundColor(Color.parseColor("#FFE16A"))
            holder.tenant.setTextColor(Color.parseColor("#135DDF"))
        } else {
            holder.card.setBackgroundColor(Color.WHITE)
            holder.tenant.setTextColor(Color.BLACK)
        }
    }

    fun getParcelle(position: Int) = items[position]

    override fun getItemCount(): Int {
        return items.size
    }

    fun deleteItem(index: Int) {
        if (index in items.indices) {
            items.removeAt(index)
            notifyItemRemoved(index)
            // Si l'élément supprimé était sélectionné, on réinitialise la sélection
            if (index == lastSelectedPosition) {
                lastSelectedPosition = -1
            }
        }
    }
}

class TenantViewHolder(itemview: View) : RecyclerView.ViewHolder(itemview) {
    val tenant: MaterialTextView = itemview.findViewById(R.id.tenant)
    val card: ConstraintLayout = itemview.findViewById(R.id.card_item_tenant)
}
