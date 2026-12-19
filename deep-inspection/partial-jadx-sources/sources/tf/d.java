package tf;

import android.content.Context;
import android.content.Intent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import gi.k;
import java.util.HashMap;
import java.util.Hashtable;
import java.util.function.Consumer;
import javax.inject.Inject;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements LogTag {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static long f23055k;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f23056e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f23057h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final j f23058i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Hashtable f23059j;

    @Inject
    public d(Context context) {
        k.m(context, "context");
        this.f23056e = context;
        this.f23057h = "EventInserter";
        final int i6 = 9;
        this.f23058i = k.G(new gf.a(i6, this));
        Hashtable hashtable = new Hashtable();
        this.f23059j = hashtable;
        if (hashtable.isEmpty()) {
            final int i10 = 0;
            hashtable.put("Open recent app", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i11 = i10;
                    d dVar = this.f23052b;
                    switch (i11) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i11 = 11;
            hashtable.put("Open app options", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i12 = i11;
                    d dVar = this.f23052b;
                    switch (i12) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i12 = 22;
            hashtable.put("Unlock app", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i13 = i12;
                    d dVar = this.f23052b;
                    switch (i13) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i13 = 24;
            hashtable.put("Stop keeping open", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i14 = i13;
                    d dVar = this.f23052b;
                    switch (i14) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i14 = 25;
            hashtable.put("Close all", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i15 = i14;
                    d dVar = this.f23052b;
                    switch (i15) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i15 = 26;
            hashtable.put("Close an app", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i16 = i15;
                    d dVar = this.f23052b;
                    switch (i16) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i16 = 27;
            hashtable.put("Select search", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i17 = i16;
                    d dVar = this.f23052b;
                    switch (i17) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i17 = 28;
            hashtable.put("Suggested apps", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i18 = i17;
                    d dVar = this.f23052b;
                    switch (i18) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i18 = 1;
            hashtable.put("Launch suggested app", new Consumer(this) { // from class: tf.c

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23054b;

                {
                    this.f23054b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i19 = i18;
                    d dVar = this.f23054b;
                    switch (i19) {
                        case 0:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_GO_TO_SETTINGS, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            Object obj2 = objArr[0];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LAUNCH_SUGGESTED_APPS, 0L, (String) obj2, null, 40, null);
                            break;
                    }
                }
            });
            hashtable.put("More Settings", new Consumer(this) { // from class: tf.c

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23054b;

                {
                    this.f23054b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i19 = i10;
                    d dVar = this.f23054b;
                    switch (i19) {
                        case 0:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_GO_TO_SETTINGS, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            Object obj2 = objArr[0];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LAUNCH_SUGGESTED_APPS, 0L, (String) obj2, null, 40, null);
                            break;
                    }
                }
            });
            hashtable.put("More Contact us", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i19 = i18;
                    d dVar = this.f23052b;
                    switch (i19) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i19 = 2;
            hashtable.put("Options App info", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i19;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i20 = 3;
            hashtable.put("Options Lock app", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i20;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i21 = 4;
            hashtable.put("Options Pin this app", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i21;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i22 = 5;
            hashtable.put("More options", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i22;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i23 = 6;
            hashtable.put("Open in split screen view", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i23;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i24 = 7;
            hashtable.put("Open in popup view", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i24;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i25 = 8;
            hashtable.put("Open in full screen view", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i25;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            hashtable.put("Keep open for quick launching", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i6;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i26 = 10;
            hashtable.put("# Keep opened", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i26;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i27 = 12;
            hashtable.put("# Locked", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i27;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i28 = 13;
            hashtable.put("Long press and Make MW", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i28;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i29 = 14;
            hashtable.put("Suggested apps setting", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i29;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i30 = 15;
            hashtable.put("Direct switch previous app", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i30;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i31 = 16;
            hashtable.put("Show handoff app", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i31;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i32 = 17;
            hashtable.put("Launch handoff app", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i32;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i33 = 18;
            hashtable.put("Open continuous app", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i33;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i34 = 19;
            hashtable.put("Close handoff cue", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i34;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i35 = 20;
            hashtable.put("Enter recents", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i35;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i36 = 21;
            hashtable.put("Next previous app by gesture swipe", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i36;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
            final int i37 = 23;
            hashtable.put("Select FGS", new Consumer(this) { // from class: tf.b

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final /* synthetic */ d f23052b;

                {
                    this.f23052b = this;
                }

                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    int i110 = i37;
                    d dVar = this.f23052b;
                    switch (i110) {
                        case 0:
                            a aVar = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar, "details");
                            Object[] objArr = aVar.f23050b;
                            k.j(objArr);
                            String string = objArr[0].toString();
                            Object obj2 = objArr[1];
                            k.k(obj2, "null cannot be cast to non-null type kotlin.String");
                            Object obj3 = objArr[2];
                            k.k(obj3, "null cannot be cast to non-null type kotlin.String");
                            HashMap map = new HashMap();
                            map.put("TYPE", (String) obj3);
                            map.put("PACKAGE", (String) obj2);
                            map.put("NthTask", string);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_RECENT_APP, 0L, null, map, 24, null);
                            break;
                        case 1:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_CONTACT_US, 0L, null, null, 56, null);
                            break;
                        case 2:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_APP_INFO, 0L, null, null, 56, null);
                            break;
                        case 3:
                            a aVar2 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar2, "details");
                            Object[] objArr2 = aVar2.f23050b;
                            k.j(objArr2);
                            Object obj4 = objArr2[0];
                            k.k(obj4, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue = ((Long) obj4).longValue();
                            Object obj5 = objArr2[1];
                            k.k(obj5, "null cannot be cast to non-null type kotlin.String");
                            HashMap map2 = new HashMap();
                            map2.put("PACKAGE", (String) obj5);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_LOCK_APP, jLongValue, null, map2, 16, null);
                            break;
                        case 4:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_PIN_THIS_APP, 0L, null, null, 56, null);
                            break;
                        case 5:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.MORE_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 6:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 7:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_POPUP_VIEW, 0L, null, null, 56, null);
                            break;
                        case 8:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPTIONS_OPEN_IN_FULL_SCREEN_VIEW, 0L, null, null, 56, null);
                            break;
                        case 9:
                            a aVar3 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar3, "details");
                            Object[] objArr3 = aVar3.f23050b;
                            k.j(objArr3);
                            Object obj6 = objArr3[0];
                            k.k(obj6, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.KEEP_OPEN_FOR_QUICK_LAUNCHING, 0L, (String) obj6, null, 40, null);
                            break;
                        case 10:
                            a aVar4 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar4, "details");
                            Object[] objArr4 = aVar4.f23050b;
                            k.j(objArr4);
                            Object obj7 = objArr4[0];
                            k.k(obj7, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_KEEP_OPENED_TASK, 0, String.valueOf(((Integer) obj7).intValue()), false, 20, null);
                            break;
                        case 11:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_APP_OPTIONS, 0L, null, null, 56, null);
                            break;
                        case 12:
                            a aVar5 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar5, "details");
                            Object[] objArr5 = aVar5.f23050b;
                            k.j(objArr5);
                            Object obj8 = objArr5[0];
                            k.k(obj8, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.COUNT_LOCKED_TASK, 0, String.valueOf(((Integer) obj8).intValue()), false, 20, null);
                            break;
                        case 13:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.LONG_PRESS_AND_MAKE_MW, 0L, null, null, 56, null);
                            break;
                        case 14:
                            a aVar6 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar6, "details");
                            Object[] objArr6 = aVar6.f23050b;
                            k.j(objArr6);
                            Object obj9 = objArr6[0];
                            k.k(obj9, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertStatusLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Status.SUGGESTED_APPS_SETTING, ((Integer) obj9).intValue(), null, false, 24, null);
                            break;
                        case 15:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            long jCurrentTimeMillis = System.currentTimeMillis() - d.f23055k;
                            if (jCurrentTimeMillis >= 0 && jCurrentTimeMillis <= 500) {
                                SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.DIRECT_SWITCH_PREVIOUS_APP, 0L, null, null, 56, null);
                                break;
                            }
                            break;
                        case 16:
                            a aVar7 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar7, "details");
                            Object[] objArr7 = aVar7.f23050b;
                            k.j(objArr7);
                            if (objArr7.length == 1) {
                                Object obj10 = objArr7[0];
                                if (obj10 instanceof Context) {
                                    k.k(obj10, "null cannot be cast to non-null type android.content.Context");
                                    Intent intent = new Intent();
                                    intent.putExtra("eventId", SALogging.Constants.Event.SHOW_HANDOFF);
                                    intent.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent.setPackage("com.samsung.android.mcfds");
                                    ((Context) obj10).sendBroadcast(intent);
                                    break;
                                }
                            }
                            break;
                        case 17:
                            a aVar8 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar8, "details");
                            Object[] objArr8 = aVar8.f23050b;
                            k.j(objArr8);
                            if (!(objArr8.length == 0)) {
                                Object obj11 = objArr8[0];
                                if (obj11 instanceof String) {
                                    k.k(obj11, "null cannot be cast to non-null type kotlin.String");
                                    Intent intent2 = new Intent();
                                    intent2.putExtra("eventId", SALogging.Constants.Event.CLICK_HANDOFF);
                                    intent2.putExtra("detail", (String) obj11);
                                    intent2.setAction("com.samsung.android.mcfds.LOG_SAMSUNG_ANALYTICS");
                                    intent2.putExtra(SALogging.Constants.Detail.KEY_TYPE, "event");
                                    intent2.putExtra("screenId", SALogging.Constants.Screen.RECENTS_HANDOFF);
                                    intent2.setPackage("com.samsung.android.mcfds");
                                    dVar.f23056e.sendBroadcast(intent2);
                                    break;
                                }
                            }
                            break;
                        case 18:
                            a aVar9 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar9, "details");
                            Object[] objArr9 = aVar9.f23050b;
                            k.j(objArr9);
                            Object obj12 = objArr9[0];
                            k.k(obj12, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.OPEN_CONTINUOUS_APP, 0L, (String) obj12, null, 40, null);
                            break;
                        case 19:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_HANDOFF_CUE, 0L, null, null, 56, null);
                            break;
                        case 20:
                            a aVar10 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar10, "details");
                            Object[] objArr10 = aVar10.f23050b;
                            k.j(objArr10);
                            Object obj13 = objArr10[0];
                            k.k(obj13, "null cannot be cast to non-null type kotlin.String");
                            String str = (String) obj13;
                            if (!k.d("OneUIHome", str) && !k.d("OtherLaunchers", str)) {
                                d.f23055k = System.currentTimeMillis();
                            }
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.ENTER_RECENTS, 0L, str, null, 40, null);
                            break;
                        case 21:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, "900", SALogging.Constants.Event.QUICK_SWITCH, 0L, null, null, 56, null);
                            break;
                        case 22:
                            a aVar11 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar11, "details");
                            Object[] objArr11 = aVar11.f23050b;
                            k.j(objArr11);
                            Object obj14 = objArr11[0];
                            k.k(obj14, "null cannot be cast to non-null type kotlin.Long");
                            long jLongValue2 = ((Long) obj14).longValue();
                            Object obj15 = objArr11[1];
                            k.k(obj15, "null cannot be cast to non-null type kotlin.String");
                            HashMap map3 = new HashMap();
                            map3.put("PACKAGE", (String) obj15);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.UNLOCK_APP, jLongValue2, null, map3, 16, null);
                            break;
                        case 23:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_FGS, 0L, null, null, 56, null);
                            break;
                        case 24:
                            a aVar12 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar12, "details");
                            Object[] objArr12 = aVar12.f23050b;
                            k.j(objArr12);
                            Object obj16 = objArr12[0];
                            k.k(obj16, "null cannot be cast to non-null type kotlin.String");
                            Object obj17 = objArr12[1];
                            k.k(obj17, "null cannot be cast to non-null type kotlin.String");
                            HashMap map4 = new HashMap();
                            map4.put("det", (String) obj16);
                            map4.put("stop", (String) obj17);
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.STOP_KEEPING_OPEN, 0L, null, map4, 24, null);
                            break;
                        case 25:
                            a aVar13 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar13, "details");
                            Object[] objArr13 = aVar13.f23050b;
                            k.j(objArr13);
                            Object obj18 = objArr13[0];
                            k.k(obj18, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_ALL, 0L, String.valueOf(((Integer) obj18).intValue()), null, 40, null);
                            break;
                        case 26:
                            a aVar14 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar14, "details");
                            Object[] objArr14 = aVar14.f23050b;
                            k.j(objArr14);
                            Object obj19 = objArr14[0];
                            k.k(obj19, "null cannot be cast to non-null type kotlin.Int");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.CLOSE_AN_APP, 0L, String.valueOf(((Integer) obj19).intValue()), null, 40, null);
                            break;
                        case 27:
                            k.m(dVar, "this$0");
                            k.m((a) obj, "details");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SELECT_SEARCH, 0L, null, null, 56, null);
                            break;
                        default:
                            a aVar15 = (a) obj;
                            k.m(dVar, "this$0");
                            k.m(aVar15, "details");
                            Object[] objArr15 = aVar15.f23050b;
                            k.j(objArr15);
                            Object obj20 = objArr15[0];
                            k.k(obj20, "null cannot be cast to non-null type kotlin.String");
                            SALogging.insertEventLog$default(dVar.b(), dVar.f23056e, SALogging.Constants.Screen.RECENTS, SALogging.Constants.Event.SUGGESTED_APPS, 0L, (String) obj20, null, 40, null);
                            break;
                    }
                }
            });
        }
    }

    public static final void a(d dVar, a aVar) {
        String str = aVar.f23049a;
        try {
            ((Consumer) dVar.f23059j.get(str)).accept(aVar);
        } catch (Exception e3) {
            LogTagBuildersKt.info(dVar, " " + str + " is failed, e : " + e3);
        }
    }

    public final SALogging b() {
        return (SALogging) this.f23058i.getValue();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f23057h;
    }
}
