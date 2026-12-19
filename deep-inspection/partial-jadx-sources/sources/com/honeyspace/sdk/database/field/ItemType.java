package com.honeyspace.sdk.database.field;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.ui.common.widget.WidgetConstant;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public enum ItemType {
    UNDEFINED(""),
    APP("app"),
    SHORTCUT(ParserConstants.TAG_SHORTCUT),
    FOLDER(ParserConstants.TAG_FOLDER),
    WIDGET(WidgetConstant.BOOT_CACHE_WIDGET_FOLDER_NAME),
    DEEP_SHORTCUT(ParserConstants.TAG_DEEP_SHORTCUT),
    PAIR_APPS("pairappsshortcut"),
    STACKED_WIDGET("stackedwidget");

    public static final Companion Companion = new Companion(null);
    private final String value;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        /* JADX WARN: Code duplicated, block: B:10:0x0020  */
        /* JADX WARN: Code duplicated, block: B:14:? A[RETURN, SYNTHETIC] */
        public final ItemType getType(String str) {
            k.m(str, "value");
            for (ItemType itemType : ItemType.values()) {
                if (k.d(itemType.getValue(), str)) {
                    if (itemType == null) {
                        return ItemType.UNDEFINED;
                    }
                    return itemType;
                }
            }
            itemType = null;
            if (itemType == null) {
                return ItemType.UNDEFINED;
            }
            return itemType;
        }
    }

    ItemType(String str) {
        this.value = str;
    }

    public final String getValue() {
        return this.value;
    }
}
