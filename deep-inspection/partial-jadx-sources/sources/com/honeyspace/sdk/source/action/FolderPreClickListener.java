package com.honeyspace.sdk.source.action;

import android.view.View;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public interface FolderPreClickListener {

    public static final class DefaultImpls {
        public static boolean onClick(FolderPreClickListener folderPreClickListener, View view, int i6) {
            k.m(view, "view");
            return false;
        }
    }

    boolean onClick(View view, int i6);
}
