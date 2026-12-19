package com.android.systemui.plugins;

import android.os.Bundle;
import android.util.Log;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class WeatherData {
    public static final Companion Companion = new Companion(null);
    public static final boolean DEBUG = true;
    public static final String DESCRIPTION_KEY = "description";
    private static final int INVALID_WEATHER_ICON_STATE = -1;
    public static final String STATE_KEY = "state";
    private static final String TAG = "WeatherData";
    public static final String TEMPERATURE_KEY = "temperature";
    public static final String USE_CELSIUS_KEY = "use_celsius";
    private final String description;
    private final WeatherStateIcon state;
    private final int temperature;
    private final boolean useCelsius;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public static /* synthetic */ void getDESCRIPTION_KEY$annotations() {
        }

        public static /* synthetic */ void getSTATE_KEY$annotations() {
        }

        public static /* synthetic */ void getTEMPERATURE_KEY$annotations() {
        }

        public static /* synthetic */ void getUSE_CELSIUS_KEY$annotations() {
        }

        private final Integer readIntFromBundle(Bundle bundle, String str) {
            try {
                String string = bundle.getString(str);
                k.l(string, "extras.getString(key)");
                return Integer.valueOf(Integer.parseInt(string));
            } catch (Exception unused) {
                return null;
            }
        }

        public final WeatherData fromBundle(Bundle bundle) {
            k.m(bundle, "extras");
            String string = bundle.getString(WeatherData.DESCRIPTION_KEY);
            WeatherStateIcon weatherStateIconFromInt = WeatherStateIcon.Companion.fromInt(bundle.getInt("state", -1));
            Integer intFromBundle = readIntFromBundle(bundle, WeatherData.TEMPERATURE_KEY);
            if (string == null || weatherStateIconFromInt == null || !bundle.containsKey(WeatherData.USE_CELSIUS_KEY) || intFromBundle == null) {
                Log.w(WeatherData.TAG, "Weather data did not parse from " + bundle);
                return null;
            }
            WeatherData weatherData = new WeatherData(string, weatherStateIconFromInt, bundle.getBoolean(WeatherData.USE_CELSIUS_KEY), intFromBundle.intValue());
            Log.i(WeatherData.TAG, "Weather data parsed " + weatherData + " from " + bundle);
            return weatherData;
        }
    }

    public enum WeatherStateIcon {
        UNKNOWN_ICON(0),
        SUNNY(1),
        CLEAR_NIGHT(2),
        MOSTLY_SUNNY(3),
        MOSTLY_CLEAR_NIGHT(4),
        PARTLY_CLOUDY(5),
        PARTLY_CLOUDY_NIGHT(6),
        MOSTLY_CLOUDY_DAY(7),
        MOSTLY_CLOUDY_NIGHT(8),
        CLOUDY(9),
        HAZE_FOG_DUST_SMOKE(10),
        DRIZZLE(11),
        HEAVY_RAIN(12),
        SHOWERS_RAIN(13),
        SCATTERED_SHOWERS_DAY(14),
        SCATTERED_SHOWERS_NIGHT(15),
        ISOLATED_SCATTERED_TSTORMS_DAY(16),
        ISOLATED_SCATTERED_TSTORMS_NIGHT(17),
        STRONG_TSTORMS(18),
        BLIZZARD(19),
        BLOWING_SNOW(20),
        FLURRIES(21),
        HEAVY_SNOW(22),
        SCATTERED_SNOW_SHOWERS_DAY(23),
        SCATTERED_SNOW_SHOWERS_NIGHT(24),
        SNOW_SHOWERS_SNOW(25),
        MIXED_RAIN_HAIL_RAIN_SLEET(26),
        SLEET_HAIL(27),
        TORNADO(28),
        TROPICAL_STORM_HURRICANE(29),
        WINDY_BREEZY(30),
        WINTRY_MIX_RAIN_SNOW(31);

        public static final Companion Companion = new Companion(null);

        /* JADX INFO: renamed from: id, reason: collision with root package name */
        private final int f4862id;

        public static final class Companion {
            private Companion() {
            }

            public /* synthetic */ Companion(f fVar) {
                this();
            }

            public final WeatherStateIcon fromInt(int i6) {
                for (WeatherStateIcon weatherStateIcon : WeatherStateIcon.values()) {
                    if (weatherStateIcon.getId() == i6) {
                        return weatherStateIcon;
                    }
                }
                return null;
            }
        }

        WeatherStateIcon(int i6) {
            this.f4862id = i6;
        }

        public final int getId() {
            return this.f4862id;
        }
    }

    public WeatherData(String str, WeatherStateIcon weatherStateIcon, boolean z2, int i6) {
        k.m(str, DESCRIPTION_KEY);
        k.m(weatherStateIcon, "state");
        this.description = str;
        this.state = weatherStateIcon;
        this.useCelsius = z2;
        this.temperature = i6;
    }

    public final String getDescription() {
        return this.description;
    }

    public final WeatherStateIcon getState() {
        return this.state;
    }

    public final int getTemperature() {
        return this.temperature;
    }

    public final boolean getUseCelsius() {
        return this.useCelsius;
    }

    public String toString() {
        String str = this.useCelsius ? "C" : "F";
        WeatherStateIcon weatherStateIcon = this.state;
        String str2 = this.description;
        int i6 = this.temperature;
        StringBuilder sb2 = new StringBuilder();
        sb2.append(weatherStateIcon);
        sb2.append(" (\"");
        sb2.append(str2);
        sb2.append("\") ");
        sb2.append(i6);
        return a.m(sb2, "°", str);
    }
}
