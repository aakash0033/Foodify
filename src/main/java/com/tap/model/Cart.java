package com.tap.model;

import java.util.HashMap;
import java.util.Map;

public class Cart {

	static Map<Integer,CartItem> items;
	
	public Cart() {
		
		 items = new HashMap<Integer,CartItem>();
		
	}

	public Map<Integer, CartItem> getItems() {
		return items;
	}

	public static void addItem(CartItem cartItem) {
		
		int menuId = cartItem.getMenuId();
		
		if(items.containsKey(menuId)) {
			
			CartItem existingItem = items.get(menuId);
			existingItem.setQty(existingItem.getQty() + 1);
			
		}else {
			items.put(menuId, cartItem);
		}
		
		
	}

	public void updateItem(Integer menuId, Integer qty) {

		if(items.containsKey(menuId)) {
			if(qty <= 0) {
				items.remove(menuId);
			}
			else {
				CartItem cartItem = items.get(menuId);
				cartItem.setQty(qty);
			}
		}
	}

	public void removeItem(Integer menuId) {

		items.remove(menuId);
	}

	
}
