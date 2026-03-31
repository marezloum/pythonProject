import { createSlice, PayloadAction } from "@reduxjs/toolkit";

export type DictionaryTypeFilter =
  | "all"
  | "general"
  | "thematic"
  | "visual"
  | "historical";
export type SortOption = "alphabet" | "popularity" | "date";

type DictionariesState = {
  searchQuery: string;
  typeFilter: DictionaryTypeFilter;
  sortBy: SortOption;
  recentSearches: string[];
};

const MAX_RECENT_SEARCHES = 5;

const initialState: DictionariesState = {
  searchQuery: "",
  typeFilter: "all",
  sortBy: "alphabet",
  recentSearches: [],
};

const dictionariesSlice = createSlice({
  name: "dictionaries",
  initialState,
  reducers: {
    setSearchQuery(state, action: PayloadAction<string>) {
      state.searchQuery = action.payload;
    },
    setTypeFilter(state, action: PayloadAction<DictionaryTypeFilter>) {
      state.typeFilter = action.payload;
    },
    setSortBy(state, action: PayloadAction<SortOption>) {
      state.sortBy = action.payload;
    },
    addRecentSearch(state, action: PayloadAction<string>) {
      const query = action.payload.trim();
      if (!query) return;
      state.recentSearches = [
        query,
        ...state.recentSearches.filter((s) => s !== query),
      ].slice(0, MAX_RECENT_SEARCHES);
    },
    loadRecentSearchesFromStorage(state, action: PayloadAction<string[]>) {
      state.recentSearches = action.payload;
    },
  },
});

export const {
  setSearchQuery,
  setTypeFilter,
  setSortBy,
  addRecentSearch,
  loadRecentSearchesFromStorage,
} = dictionariesSlice.actions;
export default dictionariesSlice.reducer;
