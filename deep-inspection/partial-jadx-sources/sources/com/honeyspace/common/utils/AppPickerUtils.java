package com.honeyspace.common.utils;

import com.honeyspace.sdk.source.entity.FolderItem;

/* JADX INFO: loaded from: classes.dex */
public final class AppPickerUtils {
    public static final AppPickerUtils INSTANCE = new AppPickerUtils();
    private static int folderId;
    private static FolderItem folderItem;
    private static boolean isAppsPicker;
    private static boolean isFolderOpened;
    private static boolean isHomeFolder;

    private AppPickerUtils() {
    }

    public static /* synthetic */ void setFolderState$default(AppPickerUtils appPickerUtils, boolean z2, int i6, FolderItem folderItem2, boolean z3, int i10, Object obj) {
        if ((i10 & 2) != 0) {
            i6 = 0;
        }
        if ((i10 & 4) != 0) {
            folderItem2 = null;
        }
        if ((i10 & 8) != 0) {
            z3 = false;
        }
        appPickerUtils.setFolderState(z2, i6, folderItem2, z3);
    }

    public final int getFolderId() {
        return folderId;
    }

    public final FolderItem getFolderItem() {
        return folderItem;
    }

    public final boolean isAppsPickerOpened() {
        return isAppsPicker;
    }

    public final boolean isFolderOpened() {
        return isFolderOpened;
    }

    public final boolean isHomeFolder() {
        return isHomeFolder;
    }

    public final void setAppsPickerState(boolean z2) {
        isAppsPicker = z2;
    }

    public final void setFolderState(boolean z2, int i6, FolderItem folderItem2, boolean z3) {
        isFolderOpened = z2;
        folderId = i6;
        folderItem = folderItem2;
        isHomeFolder = z3;
    }
}
