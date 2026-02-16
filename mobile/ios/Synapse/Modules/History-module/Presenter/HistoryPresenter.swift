//
//  HistoryPresenter.swift
//  Synapse
//
//  Created by macbook on 6/6/2022.
//

import Foundation


class HistoryPresenter: ViewToPresenterHistoryProtocol {
  
    var view: PresenterToViewHistoryProtocol?
    
    var interactor: PresenterToInteractorHistoryProtocol?
    
    var router: PresenterToRouterHistoryProtocol?
    
    private var itemsHistoryPoints = [HistoryPoints](){
        didSet {
            itemsHistoryPointsToShow = itemsHistoryPoints
        }
    }
    private var itemsHistoryGifts = [HistoryGifts](){
        didSet {
            itemsHistoryGiftsToShow = itemsHistoryGifts
        }
    }
    
    private var itemsHistoryPointsToShow = [HistoryPoints](){
        didSet {
            view?.reloadData()
        }
    }
    private var itemsHistoryGiftsToShow = [HistoryGifts](){
        didSet {
            view?.reloadData()
        }
    }
    
    func viewDidLoad() {
        view?.showLoading()
        let queue = DispatchQueue(label: "API calls")
        queue.async { [weak self] in
            self?.interactor?.getHistoryPointsApi()
        }
        queue.async { [weak self] in
            self?.interactor?.getHistoryGiftsApi()
        }
        
    }
    var numberOfItems: Int {
        itemsHistoryPointsToShow.count
    }
    
    func itemHistoryPoints(at index: Int) -> HistoryPoints {
        itemsHistoryPointsToShow[index]
    }
    
    func getAllItemsHistoryPoints() -> [HistoryPoints] {
        return itemsHistoryPointsToShow
    }
    
    func getFilterItemsHistoryPoints(type: HistoryType) {
        switch type {
        case .all:
            itemsHistoryPointsToShow = itemsHistoryPoints
        case .sent:
            itemsHistoryPointsToShow = itemsHistoryPoints.filter{$0.isReceveid == false}

        case .recieved:
            itemsHistoryPointsToShow = itemsHistoryPoints.filter{$0.isReceveid == true}

        }
    }
    
    func getFilterItemsHistoryPointPeriod(period: HistoryPeriod) {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyyy-MM-dd'T'HH:mm:ss.SSSSSSZ"
        let calendar = Calendar.current
        let calendarDate = calendar.date(byAdding: .month, value: -1, to: Date())
        let calendarDate1 = calendar.date(byAdding: .month, value: -3, to: Date())
        let calendarDate2 = calendar.date(byAdding: .month, value: -2, to: Date())


        switch period {
        case .thisWeek:
             itemsHistoryPointsToShow = itemsHistoryPoints.filter{Calendar.current.isDate(dateFormatter.date(from: $0.createdDate ?? "") ??  Date(), equalTo: Date(), toGranularity: .weekOfYear) == true }
        case .lastMonth:
            itemsHistoryPointsToShow = itemsHistoryPoints.filter({Calendar.current.isDate(calendarDate ?? Date(), equalTo: dateFormatter.date(from: $0.createdDate ?? "") ??  Date(), toGranularity: .month)})
                
                

        case .last3Months:
            itemsHistoryPointsToShow = itemsHistoryPoints.filter({(Calendar.current.isDate(calendarDate1 ?? Date(), equalTo: dateFormatter.date(from: $0.createdDate ?? "") ??  Date(), toGranularity: .month)) || (Calendar.current.isDate(calendarDate ?? Date(), equalTo: dateFormatter.date(from: $0.createdDate ?? "") ??  Date(), toGranularity: .month)) ||
                (Calendar.current.isDate(calendarDate2 ?? Date(), equalTo: dateFormatter.date(from: $0.createdDate ?? "") ??  Date(), toGranularity: .month))
            })
        }
    }
    
    func getFilterItemsHistoryGift(period: HistoryPeriod) {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyyy-MM-dd'T'HH:mm:ss.SSSSSSZ"
        let calendar = Calendar.current
        let calendarDate = calendar.date(byAdding: .month, value: -1, to: Date())
        let calendarDate1 = calendar.date(byAdding: .month, value: -3, to: Date())
        let calendarDate2 = calendar.date(byAdding: .month, value: -2, to: Date())
        switch period {
        case .thisWeek:
            itemsHistoryGiftsToShow = itemsHistoryGifts.filter{Calendar.current.isDate(dateFormatter.date(from: $0.dateValidation ?? "") ??  Date(), equalTo: Date(), toGranularity: .weekOfYear) == true }
   
        case .lastMonth:
            itemsHistoryGiftsToShow = itemsHistoryGifts.filter({Calendar.current.isDate(calendarDate ?? Date(), equalTo: dateFormatter.date(from: $0.dateValidation ?? "") ??  Date(), toGranularity: .month)})
                

        case .last3Months:

            itemsHistoryGiftsToShow = itemsHistoryGifts.filter({(Calendar.current.isDate(calendarDate1 ?? Date(), equalTo: dateFormatter.date(from: $0.dateValidation ?? "") ??  Date(), toGranularity: .month)) || (Calendar.current.isDate(calendarDate ?? Date(), equalTo: dateFormatter.date(from: $0.dateValidation ?? "") ??  Date(), toGranularity: .month)) ||
                (Calendar.current.isDate(calendarDate2 ?? Date(), equalTo: dateFormatter.date(from: $0.dateValidation ?? "") ??  Date(), toGranularity: .month))
            })
        }
    }
    
    
    var numberOfItemsGift: Int {
        itemsHistoryGiftsToShow.count
    }
    
    func itemHistoryGifts(at index: Int) -> HistoryGifts {
        itemsHistoryGiftsToShow[index]
    }
    
    func getAllItemsHistoryGifts() -> [HistoryGifts] {
        return itemsHistoryGiftsToShow
    }
    


}

extension HistoryPresenter: InteractorToPresenterHistoryProtocol {
    func didGetHistoryGifts(_ historyGifts: [HistoryGifts]) {
        view?.hideLoading()
        self.itemsHistoryGifts = historyGifts
    }
    func didGetHistoryPoints(_ historyPoints: [HistoryPoints]) {
        view?.hideLoading()
        self.itemsHistoryPoints = historyPoints
    }
    func onError() {
        view?.hideLoading()
        view?.showError()
    }
    
}
