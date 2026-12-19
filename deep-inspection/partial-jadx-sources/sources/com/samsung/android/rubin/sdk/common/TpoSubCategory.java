package com.samsung.android.rubin.sdk.common;

import gi.k;
import kotlin.jvm.internal.f;
import ug.b;

/* JADX INFO: loaded from: classes2.dex */
public enum TpoSubCategory {
    UNKNOWN(b.UNKNOWN),
    SLEEP_TIME(b.SLEEP_TIME),
    COMMUTING_TIME(b.COMMUTING_TIME),
    EXERCISE_TIME(b.EXERCISE_TIME),
    UPCOMING_EVENT(b.UPCOMING_EVENT),
    CURRENT_PLACE(b.CURRENT_PLACE),
    ALT_PLACE(b.ALT_PLACE),
    DAILY_LIVING(b.DAILY_LIVING),
    COUNTRY_INFO(b.COUNTRY_INFO),
    EXERCISE_PLACE(b.EXERCISE_PLACE),
    DESTINATION_PREDICTION(b.DESTINATION_PREDICTION),
    DRIVING(b.DRIVING),
    TRANSPORTING(b.TRANSPORTING),
    COMMUTING(b.COMMUTING),
    WAKEUP(b.WAKEUP),
    TRIP(b.TRIP),
    REFRESHING(b.REFRESHING),
    MUSIC_LISTENING(b.MUSIC_LISTENING),
    WORKING(b.WORKING),
    STUDYING(b.STUDYING),
    PRESENCE(b.PRESENCE),
    PARKING(b.PARKING),
    ONLINE_SHOPPING(b.ONLINE_SHOPPING),
    EXERCISING(b.EXERCISING),
    EATING(b.EATING),
    COOKING(b.COOKING),
    WALKING(b.WALKING),
    SMOMBIE(b.SMOMBIE),
    WATCHING_SPORTS(b.WATCHING_SPORTS),
    GARDENING(b.GARDENING),
    CARING_PETS(b.CARING_PETS),
    CARING_CHILDREN(b.CARING_CHILDREN),
    PLAYING_GAMES(b.PLAYING_GAMES),
    RELAXING(b.RELAXING),
    NIGHTLIFE(b.NIGHTLIFE);

    public static final Companion Companion = new Companion(null);
    private final b contractSubCategory;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        /* JADX WARN: Code duplicated, block: B:13:0x0022  */
        /* JADX WARN: Code duplicated, block: B:17:? A[RETURN, SYNTHETIC] */
        public final TpoSubCategory fromContractCategory(b bVar) {
            k.m(bVar, "contractSubCategory");
            for (TpoSubCategory tpoSubCategory : TpoSubCategory.values()) {
                if (tpoSubCategory.contractSubCategory == bVar) {
                    if (tpoSubCategory == null) {
                        return TpoSubCategory.UNKNOWN;
                    }
                    return tpoSubCategory;
                }
            }
            tpoSubCategory = null;
            if (tpoSubCategory == null) {
                return TpoSubCategory.UNKNOWN;
            }
            return tpoSubCategory;
        }
    }

    TpoSubCategory(b bVar) {
        this.contractSubCategory = bVar;
    }
}
