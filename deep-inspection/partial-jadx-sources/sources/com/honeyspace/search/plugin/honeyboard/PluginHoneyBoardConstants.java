package com.honeyspace.search.plugin.honeyboard;

/* JADX INFO: loaded from: classes.dex */
public final class PluginHoneyBoardConstants {
    public static final PluginHoneyBoardConstants INSTANCE = new PluginHoneyBoardConstants();
    public static final String PREF_KEY_IS_FIRST_SEARCH_MELON = "is_first_search_melon";
    public static final String PREF_PLUGIN_HONEYBOARD_INFO = "plugin_honeyboard_info";
    public static final int STATUS_LOADING = 0;
    public static final int STATUS_NOTI = 3;
    public static final int STATUS_NO_RESULTS = 1;
    public static final int STATUS_RESULTS = 2;

    public static final class Gallery {
        public static final int CONTENTS_ITEM_RATIO = 8;
        public static final Gallery INSTANCE = new Gallery();

        private Gallery() {
        }
    }

    public static final class Melon {
        public static final String CONTENTS_CATEGORY_ALBUM = "album";
        public static final String CONTENTS_CATEGORY_ARTIST = "artist";
        public static final String CONTENTS_CATEGORY_SONG = "song";
        public static final Melon INSTANCE = new Melon();

        private Melon() {
        }
    }

    private PluginHoneyBoardConstants() {
    }
}
