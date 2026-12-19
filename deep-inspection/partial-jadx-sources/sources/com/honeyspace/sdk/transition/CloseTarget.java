package com.honeyspace.sdk.transition;

import android.content.ComponentName;
import android.os.UserHandle;
import android.view.View;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.AppsButtonItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.ModelItemSupplier;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.parser.a;
import com.samsung.android.gtscell.data.FieldName;
import gi.k;
import i4.e;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public interface CloseTarget {
    Value findCloseTarget(Key key, boolean z2);

    ModelItemSupplier getTargetItemSupplier(List<? extends ModelItemSupplier> list, Key key, List<ComponentKey> list2);

    public static final class Value {
        private final ComponentName component;
        private final boolean isTargetShortcut;
        private final View view;

        public Value(View view, ComponentName componentName, boolean z2) {
            k.m(view, "view");
            this.view = view;
            this.component = componentName;
            this.isTargetShortcut = z2;
        }

        public static /* synthetic */ Value copy$default(Value value, View view, ComponentName componentName, boolean z2, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                view = value.view;
            }
            if ((i6 & 2) != 0) {
                componentName = value.component;
            }
            if ((i6 & 4) != 0) {
                z2 = value.isTargetShortcut;
            }
            return value.copy(view, componentName, z2);
        }

        public final View component1() {
            return this.view;
        }

        public final ComponentName component2() {
            return this.component;
        }

        public final boolean component3() {
            return this.isTargetShortcut;
        }

        public final Value copy(View view, ComponentName componentName, boolean z2) {
            k.m(view, "view");
            return new Value(view, componentName, z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Value)) {
                return false;
            }
            Value value = (Value) obj;
            return k.d(this.view, value.view) && k.d(this.component, value.component) && this.isTargetShortcut == value.isTargetShortcut;
        }

        public final ComponentName getComponent() {
            return this.component;
        }

        public final View getView() {
            return this.view;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v5, types: [int] */
        /* JADX WARN: Type inference failed for: r2v2, types: [int] */
        /* JADX WARN: Type inference failed for: r2v3 */
        /* JADX WARN: Type inference failed for: r2v4 */
        public int hashCode() {
            int iHashCode = this.view.hashCode() * 31;
            ComponentName componentName = this.component;
            int iHashCode2 = (iHashCode + (componentName == null ? 0 : componentName.hashCode())) * 31;
            boolean z2 = this.isTargetShortcut;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            return iHashCode2 + r10;
        }

        public final boolean isTargetShortcut() {
            return this.isTargetShortcut;
        }

        public String toString() {
            View view = this.view;
            ComponentName componentName = this.component;
            boolean z2 = this.isTargetShortcut;
            StringBuilder sb2 = new StringBuilder("Value(view=");
            sb2.append(view);
            sb2.append(", component=");
            sb2.append(componentName);
            sb2.append(", isTargetShortcut=");
            return a.n(sb2, z2, ")");
        }

        public /* synthetic */ Value(View view, ComponentName componentName, boolean z2, int i6, f fVar) {
            this(view, componentName, (i6 & 4) != 0 ? false : z2);
        }
    }

    public static final class Key {
        private final int cookie;
        private final boolean isMultiTarget;
        private final String packageName;
        private final UserHandle user;

        public Key(int i6, String str, UserHandle userHandle, boolean z2) {
            k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
            k.m(userHandle, "user");
            this.cookie = i6;
            this.packageName = str;
            this.user = userHandle;
            this.isMultiTarget = z2;
        }

        public static /* synthetic */ Key copy$default(Key key, int i6, String str, UserHandle userHandle, boolean z2, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                i6 = key.cookie;
            }
            if ((i10 & 2) != 0) {
                str = key.packageName;
            }
            if ((i10 & 4) != 0) {
                userHandle = key.user;
            }
            if ((i10 & 8) != 0) {
                z2 = key.isMultiTarget;
            }
            return key.copy(i6, str, userHandle, z2);
        }

        public final int component1() {
            return this.cookie;
        }

        public final String component2() {
            return this.packageName;
        }

        public final UserHandle component3() {
            return this.user;
        }

        public final boolean component4() {
            return this.isMultiTarget;
        }

        public final Key copy(int i6, String str, UserHandle userHandle, boolean z2) {
            k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
            k.m(userHandle, "user");
            return new Key(i6, str, userHandle, z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Key)) {
                return false;
            }
            Key key = (Key) obj;
            return this.cookie == key.cookie && k.d(this.packageName, key.packageName) && k.d(this.user, key.user) && this.isMultiTarget == key.isMultiTarget;
        }

        public final int getCookie() {
            return this.cookie;
        }

        public final String getPackageName() {
            return this.packageName;
        }

        public final UserHandle getUser() {
            return this.user;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r1v5, types: [int] */
        /* JADX WARN: Type inference failed for: r3v2, types: [int] */
        /* JADX WARN: Type inference failed for: r3v3 */
        /* JADX WARN: Type inference failed for: r3v4 */
        public int hashCode() {
            int iHashCode = (this.user.hashCode() + e.f(this.packageName, Integer.hashCode(this.cookie) * 31, 31)) * 31;
            boolean z2 = this.isMultiTarget;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            return iHashCode + r10;
        }

        public final boolean isMultiTarget() {
            return this.isMultiTarget;
        }

        public String toString() {
            int i6 = this.cookie;
            String str = this.packageName;
            UserHandle userHandle = this.user;
            boolean z2 = this.isMultiTarget;
            StringBuilder sbL = e.l("Key(cookie=", i6, ", packageName=", str, ", user=");
            sbL.append(userHandle);
            sbL.append(", isMultiTarget=");
            sbL.append(z2);
            sbL.append(")");
            return sbL.toString();
        }

        public /* synthetic */ Key(int i6, String str, UserHandle userHandle, boolean z2, int i10, f fVar) {
            this(i6, str, userHandle, (i10 & 8) != 0 ? false : z2);
        }
    }

    public static final class DefaultImpls {
        public static Value findCloseTarget(CloseTarget closeTarget, Key key, boolean z2) {
            k.m(key, "key");
            return null;
        }

        public static /* synthetic */ Value findCloseTarget$default(CloseTarget closeTarget, Key key, boolean z2, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: findCloseTarget");
            }
            if ((i6 & 2) != 0) {
                z2 = false;
            }
            return closeTarget.findCloseTarget(key, z2);
        }

        public static ModelItemSupplier getTargetItemSupplier(CloseTarget closeTarget, List<? extends ModelItemSupplier> list, Key key, List<ComponentKey> list2) {
            k.m(list, FieldName.ITEMS);
            k.m(key, "key");
            ModelItemSupplier modelItemSupplier = null;
            for (ModelItemSupplier modelItemSupplier2 : list) {
                if (!(modelItemSupplier2.getItem() instanceof AppsButtonItem)) {
                    if (isCookieMatchedItem(closeTarget, modelItemSupplier2.getItem(), key.getCookie())) {
                        return modelItemSupplier2;
                    }
                    if (isPackageAndUserMatchedItem(closeTarget, modelItemSupplier2.getItem(), key)) {
                        modelItemSupplier = modelItemSupplier2;
                    }
                }
            }
            if (list2 != null) {
                Iterator<T> it = list2.iterator();
                while (it.hasNext()) {
                    if (isComponentKeyMatched(closeTarget, (ComponentKey) it.next(), key)) {
                        return null;
                    }
                }
            }
            return modelItemSupplier;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ModelItemSupplier getTargetItemSupplier$default(CloseTarget closeTarget, List list, Key key, List list2, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getTargetItemSupplier");
            }
            if ((i6 & 4) != 0) {
                list2 = null;
            }
            return closeTarget.getTargetItemSupplier(list, key, list2);
        }

        private static boolean isComponentKeyMatched(CloseTarget closeTarget, ComponentKey componentKey, Key key) {
            return k.d(componentKey.getPackageName(), key.getPackageName()) && k.d(componentKey.getUser(), key.getUser());
        }

        private static boolean isCookieMatchedItem(CloseTarget closeTarget, BaseItem baseItem, int i6) {
            if (baseItem instanceof FolderItem) {
                return isMatchedItemInFolder(closeTarget, (FolderItem) baseItem, i6);
            }
            return baseItem.getId() == i6;
        }

        private static boolean isMatchedItemInFolder(CloseTarget closeTarget, FolderItem folderItem, Key key) {
            Map<IconItem, Integer> children = folderItem.getChildren();
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            for (Map.Entry<IconItem, Integer> entry : children.entrySet()) {
                if (isPackageAndUserMatchedItem(closeTarget, entry.getKey(), key)) {
                    linkedHashMap.put(entry.getKey(), entry.getValue());
                }
            }
            return !linkedHashMap.isEmpty();
        }

        private static boolean isPackageAndUserMatchedItem(CloseTarget closeTarget, BaseItem baseItem, Key key) {
            if (baseItem instanceof AppItem) {
                AppItem appItem = (AppItem) baseItem;
                return k.d(appItem.getComponent().getPackageName(), key.getPackageName()) && k.d(appItem.getComponent().getUser(), key.getUser());
            }
            if (baseItem instanceof FolderItem) {
                return isMatchedItemInFolder(closeTarget, (FolderItem) baseItem, key);
            }
            if (baseItem instanceof PairAppsItem) {
                return isPairAppsMatched(closeTarget, (PairAppsItem) baseItem, key);
            }
            return false;
        }

        private static boolean isPairAppsMatched(CloseTarget closeTarget, PairAppsItem pairAppsItem, Key key) {
            return key.isMultiTarget() && k.d(pairAppsItem.getChildrenPackageAndUserData(), key.getPackageName());
        }

        private static boolean isMatchedItemInFolder(CloseTarget closeTarget, FolderItem folderItem, int i6) {
            Map<IconItem, Integer> children = folderItem.getChildren();
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            Iterator<Map.Entry<IconItem, Integer>> it = children.entrySet().iterator();
            while (true) {
                if (it.hasNext()) {
                    Map.Entry<IconItem, Integer> next = it.next();
                    if (next.getKey().getId() == i6) {
                        linkedHashMap.put(next.getKey(), next.getValue());
                    }
                } else {
                    return !linkedHashMap.isEmpty();
                }
            }
        }
    }
}
