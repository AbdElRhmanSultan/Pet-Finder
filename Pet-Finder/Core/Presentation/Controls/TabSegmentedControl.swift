//
//  TabSegmentedControl.swift
//  Pet-Finder
//
//  Created by Abdelrhman Sultan on 20/12/2023.
//

import SwiftUI

struct TabSegmentedControl: View {
    
    @Binding var selectedIndex: Int
    
    @State var selectedIndexForAnimation: Int = 0
    
    var options: [String]
    
    var selectedTextColor: Color = .Items.selectedTab
    var notSelectedTextColor: Color = .Items.textBlack
    var backgroundColor: Color = .Items.background
    
    var withAnimations: Bool = true
    var animationDuration: Double = 0.1
    
    init(selectedIndex: Binding<Int>, options: [String]) {
        self._selectedIndex = selectedIndex
        self._selectedIndexForAnimation = State(wrappedValue: selectedIndex.wrappedValue)
        self.options = options
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Divider()
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    Spacer()
                    ForEach(options.indices, id:\.self) { index in
                        let isSelected = selectedIndexForAnimation == index
                        
                        Button(action: {
                            selectedIndex = index
                            updateAnimationSelectedIndex(to: index)
                        }, label:  {
                            Text(options[index])
                                .foregroundColor(notSelectedTextColor)
                                .font(.subheadline)
                                .padding(.vertical, 12)
                                .padding(.horizontal, 12)
                                .background( isSelected ? Color.Items.selectedTab : Color.clear)
                                .cornerRadius(10)
                        })
                        .overlay {
                            VStack {
                                Spacer()
                                Rectangle()
                                    .fill(isSelected ? Color.Items.selectedTab : Color.clear)
                                    .cornerRadius(2)
                                    .frame(height: 1)
                            }
                        }
                        Spacer()
                    }
                }
            }
        }
    }
    
    private func updateAnimationSelectedIndex(to index: Int) {
        if withAnimations {
            withOptionalAnimation(Animation.linear(duration: animationDuration)) {
                selectedIndexForAnimation = index
            }
        }
        else {
            selectedIndexForAnimation = index
        }
    }
}

struct TabSegmentedControl_Previews: PreviewProvider {
    static var previews: some View {
        TabSegmentedControlTest()
    }
}

struct TabSegmentedControlTest: View {
    @State private var selectedIndex = 0
    
    var options = ["Option1","Option2","Option3","Option4","Option3","Option4"]
    
    var body: some View {
        VStack {
            TabSegmentedControl(selectedIndex: $selectedIndex, options: options)
                .frame(height: 60)
        }
    }
}
