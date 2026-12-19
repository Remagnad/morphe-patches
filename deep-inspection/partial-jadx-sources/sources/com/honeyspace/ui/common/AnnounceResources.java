package com.honeyspace.ui.common;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;
import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class AnnounceResources {
    public static final long ANNOUNCE_DELAY_MEDIUM = 2500;
    public static final long ANNOUNCE_DELAY_SHORT = 1500;
    public static final int APPS_SCREEN = 1;
    public static final Companion Companion = new Companion(null);
    public static final int HOME_SCREEN = 0;
    private final Context context;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    public AnnounceResources(Context context) {
        k.m(context, "context");
        this.context = context;
    }

    public final String getAddToFolder(String str) {
        String string = this.context.getString(R.string.add_to_folder);
        k.l(string, "context.getString(R.string.add_to_folder)");
        String str2 = String.format(string, Arrays.copyOf(new Object[]{str}, 1));
        k.l(str2, "format(format, *args)");
        return str2;
    }

    public final Context getContext() {
        return this.context;
    }

    public final String getCreateFolder(String str) {
        String string = this.context.getString(R.string.create_folder_with);
        k.l(string, "context.getString(R.string.create_folder_with)");
        String str2 = String.format(string, Arrays.copyOf(new Object[]{str}, 1));
        k.l(str2, "format(format, *args)");
        return str2;
    }

    public final String getFolderCreated() {
        return this.context.getString(R.string.folder_created);
    }

    public final String getItemMoved() {
        return this.context.getString(R.string.item_moved);
    }

    public final String getMoveToEmptyCell(Point point) {
        k.m(point, "cell");
        String string = this.context.getString(R.string.move_to_empty_cell);
        k.l(string, "context.getString(R.string.move_to_empty_cell)");
        String str = String.format(string, Arrays.copyOf(new Object[]{Integer.valueOf(point.y + 1), Integer.valueOf(point.x + 1)}, 2));
        k.l(str, "format(format, *args)");
        return str;
    }

    public final String getMovedIntoFolder() {
        return this.context.getString(R.string.added_to_folder);
    }

    public final String getPageInfo(int i6, int i10, int i11, int i12) {
        String string = this.context.getString(R.string.default_scroll_format, Integer.valueOf(i6), Integer.valueOf(i10));
        if (i11 == 0) {
            string = com.honeyspace.ui.common.parser.a.k(this.context.getString(R.string.home_screen_label), " ", string);
        } else if (i11 == 1) {
            string = com.honeyspace.ui.common.parser.a.k(this.context.getString(R.string.apps_screen_label), " ", string);
        }
        if (i12 == i6 - 1) {
            string = com.honeyspace.ui.common.parser.a.k(string, ", ", this.context.getString(R.string.default_page));
        }
        k.l(string, "pageInfo");
        return string;
    }

    public final String getRemovedFromHome(String str) {
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        String string = this.context.getString(R.string.item_removed_from_home);
        k.l(string, "context.getString(R.string.item_removed_from_home)");
        String str2 = String.format(string, Arrays.copyOf(new Object[]{str}, 1));
        k.l(str2, "format(format, *args)");
        return str2;
    }
}
