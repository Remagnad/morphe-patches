package com.samsung.app.honeyspace.edge.appsedge.common.entity;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.util.SplitBounds;
import gi.k;
import java.util.Map;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public abstract class AppsEdgeItem implements LogTag {

    public static final class App extends AppsEdgeItem implements ModelItemSupplier {
        private boolean _isFavorite;
        private boolean _isSelected;
        private final IconItem _item;
        private final int _position;
        private String _searchWord;
        private boolean isAdded;
        private boolean isDummy;
        private boolean isEmpty;
        private boolean isFavorite;
        private boolean isSelected;
        private IconItem item;
        private String key;
        private String label;
        private int position;
        private String searchWord;
        private int startPos;
        private final String tag;
        private int taskId;
        private String type;

        public /* synthetic */ App(IconItem iconItem, int i6, boolean z2, boolean z3, String str, int i10, f fVar) {
            this(iconItem, i6, (i10 & 4) != 0 ? false : z2, (i10 & 8) != 0 ? true : z3, (i10 & 16) != 0 ? "" : str);
        }

        public static /* synthetic */ App copy$default(App app, IconItem iconItem, int i6, boolean z2, boolean z3, String str, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                iconItem = app._item;
            }
            if ((i10 & 2) != 0) {
                i6 = app._position;
            }
            int i11 = i6;
            if ((i10 & 4) != 0) {
                z2 = app._isSelected;
            }
            boolean z9 = z2;
            if ((i10 & 8) != 0) {
                z3 = app._isFavorite;
            }
            boolean z10 = z3;
            if ((i10 & 16) != 0) {
                str = app._searchWord;
            }
            return app.copy(iconItem, i11, z9, z10, str);
        }

        public final IconItem component1() {
            return this._item;
        }

        public final int component2() {
            return this._position;
        }

        public final boolean component3() {
            return this._isSelected;
        }

        public final boolean component4() {
            return this._isFavorite;
        }

        public final String component5() {
            return this._searchWord;
        }

        public final App copy(IconItem iconItem, int i6, boolean z2, boolean z3, String str) {
            k.m(iconItem, "_item");
            k.m(str, "_searchWord");
            return new App(iconItem, i6, z2, z3, str);
        }

        public boolean equals(Object obj) {
            ComponentKey component;
            ComponentKey component2;
            if (!(obj instanceof App)) {
                return false;
            }
            IconItem item = getItem();
            AppItem appItem = item instanceof AppItem ? (AppItem) item : null;
            if (appItem != null && (component = appItem.getComponent()) != null) {
                App app = (App) obj;
                IconItem item2 = app.getItem();
                AppItem appItem2 = item2 instanceof AppItem ? (AppItem) item2 : null;
                return appItem2 != null && (component2 = appItem2.getComponent()) != null && k.d(component, component2) && isSelected() == app.isSelected() && k.d(getSearchWord(), app.getSearchWord());
            }
            return false;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public String getKey() {
            return this.key;
        }

        public final String getLabel() {
            return this.label;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public int getPosition() {
            return this.position;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public String getSearchWord() {
            return this.searchWord;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public int getStartPos() {
            return this.startPos;
        }

        @Override // com.honeyspace.common.log.LogTag
        public String getTag() {
            return this.tag;
        }

        public final int getTaskId() {
            return this.taskId;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public String getType() {
            return this.type;
        }

        public final boolean get_isFavorite() {
            return this._isFavorite;
        }

        public final boolean get_isSelected() {
            return this._isSelected;
        }

        public final IconItem get_item() {
            return this._item;
        }

        public final int get_position() {
            return this._position;
        }

        public final String get_searchWord() {
            return this._searchWord;
        }

        public int hashCode() {
            return super.hashCode();
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isAdded() {
            return this.isAdded;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isDummy() {
            return this.isDummy;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isEmpty() {
            return this.isEmpty;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isFavorite() {
            return this.isFavorite;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isSelected() {
            return this.isSelected;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setAdded(boolean z2) {
            this.isAdded = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setDummy(boolean z2) {
            this.isDummy = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setEmpty(boolean z2) {
            this.isEmpty = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setFavorite(boolean z2) {
            this.isFavorite = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setItem(IconItem iconItem) {
            k.m(iconItem, "<set-?>");
            this.item = iconItem;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setKey(String str) {
            this.key = str;
        }

        public final void setLabel(String str) {
            this.label = str;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setPosition(int i6) {
            this.position = i6;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setSearchWord(String str) {
            k.m(str, "<set-?>");
            this.searchWord = str;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setSelected(boolean z2) {
            this.isSelected = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setStartPos(int i6) {
            this.startPos = i6;
        }

        public final void setTaskId(int i6) {
            this.taskId = i6;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setType(String str) {
            k.m(str, "<set-?>");
            this.type = str;
        }

        public final void set_isFavorite(boolean z2) {
            this._isFavorite = z2;
        }

        public final void set_isSelected(boolean z2) {
            this._isSelected = z2;
        }

        public final void set_searchWord(String str) {
            k.m(str, "<set-?>");
            this._searchWord = str;
        }

        public String toString() {
            return "App(" + getItem() + ")";
        }

        /* JADX WARN: Illegal instructions before constructor call */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v2, types: [kotlin.jvm.internal.f] */
        /* JADX WARN: Type inference failed for: r0v4, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r0v5 */
        public App(IconItem iconItem, int i6, boolean z2, boolean z3, String str) {
            ComponentKey component;
            k.m(iconItem, "_item");
            k.m(str, "_searchWord");
            String string = 0;
            string = 0;
            super(string);
            this._item = iconItem;
            this._position = i6;
            this._isSelected = z2;
            this._isFavorite = z3;
            this._searchWord = str;
            this.tag = "AppsEdge.App";
            this.item = iconItem;
            this.position = i6;
            this.type = ItemType.APP.getValue();
            this.isSelected = this._isSelected;
            this.isFavorite = this._isFavorite;
            this.searchWord = this._searchWord;
            this.startPos = -1;
            this.taskId = -1;
            IconItem item = getItem();
            AppItem appItem = item instanceof AppItem ? (AppItem) item : null;
            if (appItem != null && (component = appItem.getComponent()) != null) {
                string = component.toString();
            }
            this.key = string;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public AppsEdgeItem copy(boolean z2) {
            return copy(this._item, this._position, z2, this._isFavorite, this._searchWord);
        }

        @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
        public IconItem getItem() {
            return this.item;
        }
    }

    public static final class Folder extends AppsEdgeItem implements ModelItemSupplier {
        private boolean _isFavorite;
        private final IconItem _item;
        private final int _position;
        private boolean isAdded;
        private boolean isDummy;
        private boolean isEmpty;
        private boolean isFavorite;
        private boolean isSelected;
        private IconItem item;
        private String key;
        private int position;
        private String searchWord;
        private int startPos;
        private final String tag;
        private String type;

        public /* synthetic */ Folder(IconItem iconItem, int i6, boolean z2, int i10, f fVar) {
            this(iconItem, i6, (i10 & 4) != 0 ? true : z2);
        }

        public static /* synthetic */ Folder copy$default(Folder folder, IconItem iconItem, int i6, boolean z2, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                iconItem = folder._item;
            }
            if ((i10 & 2) != 0) {
                i6 = folder._position;
            }
            if ((i10 & 4) != 0) {
                z2 = folder._isFavorite;
            }
            return folder.copy(iconItem, i6, z2);
        }

        public final IconItem component1() {
            return this._item;
        }

        public final int component2() {
            return this._position;
        }

        public final boolean component3() {
            return this._isFavorite;
        }

        public final Folder copy(IconItem iconItem, int i6, boolean z2) {
            k.m(iconItem, "_item");
            return new Folder(iconItem, i6, z2);
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof Folder)) {
                return false;
            }
            IconItem item = getItem();
            FolderItem folderItem = item instanceof FolderItem ? (FolderItem) item : null;
            if (folderItem == null) {
                return false;
            }
            IconItem item2 = ((Folder) obj).getItem();
            FolderItem folderItem2 = item2 instanceof FolderItem ? (FolderItem) item2 : null;
            return folderItem2 != null && k.d(folderItem.getLabel().getValue(), folderItem2.getLabel().getValue()) && k.d(folderItem.getColor().getValue(), folderItem2.getColor().getValue()) && folderItem.getChildren().size() == folderItem2.getChildren().size();
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public String getKey() {
            return this.key;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public int getPosition() {
            return this.position;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public String getSearchWord() {
            return this.searchWord;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public int getStartPos() {
            return this.startPos;
        }

        @Override // com.honeyspace.common.log.LogTag
        public String getTag() {
            return this.tag;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public String getType() {
            return this.type;
        }

        public final boolean get_isFavorite() {
            return this._isFavorite;
        }

        public final IconItem get_item() {
            return this._item;
        }

        public final int get_position() {
            return this._position;
        }

        public int hashCode() {
            return super.hashCode();
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isAdded() {
            return this.isAdded;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isDummy() {
            return this.isDummy;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isEmpty() {
            return this.isEmpty;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isFavorite() {
            return this.isFavorite;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isSelected() {
            return this.isSelected;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setAdded(boolean z2) {
            this.isAdded = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setDummy(boolean z2) {
            this.isDummy = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setEmpty(boolean z2) {
            this.isEmpty = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setFavorite(boolean z2) {
            this.isFavorite = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setItem(IconItem iconItem) {
            k.m(iconItem, "<set-?>");
            this.item = iconItem;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setKey(String str) {
            this.key = str;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setPosition(int i6) {
            this.position = i6;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setSearchWord(String str) {
            k.m(str, "<set-?>");
            this.searchWord = str;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setSelected(boolean z2) {
            this.isSelected = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setStartPos(int i6) {
            this.startPos = i6;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setType(String str) {
            k.m(str, "<set-?>");
            this.type = str;
        }

        public final void set_isFavorite(boolean z2) {
            this._isFavorite = z2;
        }

        public String toString() {
            IconItem item = getItem();
            FolderItem folderItem = item instanceof FolderItem ? (FolderItem) item : null;
            if (folderItem == null) {
                return "";
            }
            String str = "Folder(" + folderItem;
            for (Map.Entry<IconItem, Integer> entry : folderItem.getChildren().entrySet()) {
                str = ((Object) str) + " " + entry.getKey().getId() + " " + ((Object) entry.getKey().getLabel().getValue());
            }
            return ((Object) str) + ")";
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public Folder(IconItem iconItem, int i6, boolean z2) {
            super(0 == true ? 1 : 0);
            k.m(iconItem, "_item");
            this._item = iconItem;
            this._position = i6;
            this._isFavorite = z2;
            this.tag = "AppsEdge.Folder";
            this.item = iconItem;
            this.position = i6;
            this.type = ItemType.FOLDER.getValue();
            this.isFavorite = this._isFavorite;
            this.searchWord = "";
            this.startPos = -1;
            IconItem item = getItem();
            FolderItem folderItem = item instanceof FolderItem ? (FolderItem) item : null;
            this.key = folderItem != null ? Integer.valueOf(folderItem.getId()).toString() : null;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public AppsEdgeItem copy(boolean z2) {
            return copy(getItem(), getPosition(), isFavorite());
        }

        @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
        public IconItem getItem() {
            return this.item;
        }
    }

    public static final class Pair extends AppsEdgeItem implements ModelItemSupplier {
        private boolean _isFavorite;
        private final PairAppsItem _item;
        private final int _position;
        private boolean isAdded;
        private boolean isDummy;
        private boolean isEmpty;
        private boolean isFavorite;
        private boolean isSelected;
        private IconItem item;
        private String key;
        private int position;
        private String searchWord;
        private final SplitBounds splitBounds;
        private int startPos;
        private final String tag;
        private final Integer[] taskIds;
        private String type;

        public /* synthetic */ Pair(PairAppsItem pairAppsItem, int i6, boolean z2, SplitBounds splitBounds, int i10, f fVar) {
            this(pairAppsItem, i6, (i10 & 4) != 0 ? true : z2, (i10 & 8) != 0 ? null : splitBounds);
        }

        public static /* synthetic */ Pair copy$default(Pair pair, PairAppsItem pairAppsItem, int i6, boolean z2, SplitBounds splitBounds, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                pairAppsItem = pair._item;
            }
            if ((i10 & 2) != 0) {
                i6 = pair._position;
            }
            if ((i10 & 4) != 0) {
                z2 = pair._isFavorite;
            }
            if ((i10 & 8) != 0) {
                splitBounds = pair.splitBounds;
            }
            return pair.copy(pairAppsItem, i6, z2, splitBounds);
        }

        public final PairAppsItem component1() {
            return this._item;
        }

        public final int component2() {
            return this._position;
        }

        public final boolean component3() {
            return this._isFavorite;
        }

        public final SplitBounds component4() {
            return this.splitBounds;
        }

        public final Pair copy(PairAppsItem pairAppsItem, int i6, boolean z2, SplitBounds splitBounds) {
            k.m(pairAppsItem, "_item");
            return new Pair(pairAppsItem, i6, z2, splitBounds);
        }

        public boolean equals(Object obj) {
            if (!(obj instanceof Pair)) {
                return false;
            }
            IconItem item = getItem();
            PairAppsItem pairAppsItem = item instanceof PairAppsItem ? (PairAppsItem) item : null;
            if (pairAppsItem == null) {
                return false;
            }
            IconItem item2 = ((Pair) obj).getItem();
            PairAppsItem pairAppsItem2 = item2 instanceof PairAppsItem ? (PairAppsItem) item2 : null;
            return pairAppsItem2 != null && k.d(pairAppsItem.getData(), pairAppsItem2.getData());
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public String getKey() {
            return this.key;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public int getPosition() {
            return this.position;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public String getSearchWord() {
            return this.searchWord;
        }

        public final SplitBounds getSplitBounds() {
            return this.splitBounds;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public int getStartPos() {
            return this.startPos;
        }

        @Override // com.honeyspace.common.log.LogTag
        public String getTag() {
            return this.tag;
        }

        public final Integer[] getTaskIds() {
            return this.taskIds;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public String getType() {
            return this.type;
        }

        public final boolean get_isFavorite() {
            return this._isFavorite;
        }

        public final PairAppsItem get_item() {
            return this._item;
        }

        public final int get_position() {
            return this._position;
        }

        public int hashCode() {
            return super.hashCode();
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isAdded() {
            return this.isAdded;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isDummy() {
            return this.isDummy;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isEmpty() {
            return this.isEmpty;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isFavorite() {
            return this.isFavorite;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public boolean isSelected() {
            return this.isSelected;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setAdded(boolean z2) {
            this.isAdded = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setDummy(boolean z2) {
            this.isDummy = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setEmpty(boolean z2) {
            this.isEmpty = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setFavorite(boolean z2) {
            this.isFavorite = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setItem(IconItem iconItem) {
            k.m(iconItem, "<set-?>");
            this.item = iconItem;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setKey(String str) {
            this.key = str;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setPosition(int i6) {
            this.position = i6;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setSearchWord(String str) {
            k.m(str, "<set-?>");
            this.searchWord = str;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setSelected(boolean z2) {
            this.isSelected = z2;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setStartPos(int i6) {
            this.startPos = i6;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public void setType(String str) {
            k.m(str, "<set-?>");
            this.type = str;
        }

        public final void set_isFavorite(boolean z2) {
            this._isFavorite = z2;
        }

        public String toString() {
            return "Pair(" + getItem() + ")";
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public Pair(PairAppsItem pairAppsItem, int i6, boolean z2, SplitBounds splitBounds) {
            super(null == true ? 1 : 0);
            k.m(pairAppsItem, "_item");
            this._item = pairAppsItem;
            this._position = i6;
            this._isFavorite = z2;
            this.splitBounds = splitBounds;
            this.tag = "AppsEdge.Pair";
            this.item = pairAppsItem;
            this.position = i6;
            this.type = ItemType.PAIR_APPS.getValue();
            this.isFavorite = this._isFavorite;
            this.searchWord = "";
            this.startPos = -1;
            this.taskIds = new Integer[]{-1, -1, -1};
            IconItem item = getItem();
            PairAppsItem pairAppsItem2 = item instanceof PairAppsItem ? (PairAppsItem) item : null;
            this.key = pairAppsItem2 != null ? pairAppsItem2.getData() : null;
        }

        @Override // com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem
        public AppsEdgeItem copy(boolean z2) {
            IconItem item = getItem();
            k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem");
            return copy$default(this, (PairAppsItem) item, getPosition(), isFavorite(), null, 8, null);
        }

        @Override // com.honeyspace.sdk.source.entity.ModelItemSupplier
        public IconItem getItem() {
            return this.item;
        }
    }

    private AppsEdgeItem() {
    }

    public /* synthetic */ AppsEdgeItem(f fVar) {
        this();
    }

    public abstract AppsEdgeItem copy(boolean z2);

    public abstract IconItem getItem();

    public abstract String getKey();

    public abstract int getPosition();

    public abstract String getSearchWord();

    public abstract int getStartPos();

    public abstract String getType();

    public abstract boolean isAdded();

    public abstract boolean isDummy();

    public abstract boolean isEmpty();

    public abstract boolean isFavorite();

    public abstract boolean isSelected();

    public abstract void setAdded(boolean z2);

    public abstract void setDummy(boolean z2);

    public abstract void setEmpty(boolean z2);

    public abstract void setFavorite(boolean z2);

    public abstract void setItem(IconItem iconItem);

    public abstract void setKey(String str);

    public abstract void setPosition(int i6);

    public abstract void setSearchWord(String str);

    public abstract void setSelected(boolean z2);

    public abstract void setStartPos(int i6);

    public abstract void setType(String str);
}
