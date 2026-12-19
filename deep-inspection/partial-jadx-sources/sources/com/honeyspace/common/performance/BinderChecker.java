package com.honeyspace.common.performance;

import android.content.Context;
import android.os.IBinder;
import com.honeyspace.common.R;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.parser.a;
import dagger.hilt.android.internal.ThreadUtil;
import dagger.hilt.android.qualifiers.ApplicationContext;
import dn.n;
import gi.k;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class BinderChecker implements LogTag {
    public static final String CLASS_BINDER = "android.os.Binder";
    public static final String CLASS_PROXY_TRANSACT_LISTENER = "android.os.Binder$ProxyTransactListener";
    public static final Companion Companion = new Companion(null);
    public static final String LINE_PREFIX = "  ";
    public static final int MAX_DEPTH = 20;
    public static final String METHOD_SET_PROXY_TRANSACT_LISTENER = "setProxyTransactListener";
    private static final long NANO = 1000000;
    public static final String ON_TRANSACTION_ENDED = "onTransactEnded";
    public static final String ON_TRANSACTION_STARTED = "onTransactStarted";
    public static final int START_DEPTH = 9;
    private static int sTraceBinderCallCount;
    private String[] allowList;
    private String binderOption;
    private HashMap<String, Long> collector;
    private final Context context;
    private boolean enabled;
    private Level level;
    private Object proxy;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        private final boolean areSamePackages(String str, String str2) {
            List listD0 = n.D0(str, new String[]{"."});
            List listD1 = n.D0(str2, new String[]{"."});
            return k.d(listD0.get(0), listD1.get(0)) && k.d(listD0.get(1), listD1.get(1));
        }

        private final String getCaller(StackTraceElement[] stackTraceElementArr, int i6) {
            int i10 = i6 + 9;
            if (i10 >= stackTraceElementArr.length) {
                return null;
            }
            StackTraceElement stackTraceElement = stackTraceElementArr[i10];
            return stackTraceElement.getClassName() + "." + stackTraceElement.getMethodName() + PairAppsItem.DELIMITER_USER_ID + stackTraceElement.getLineNumber();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final String getCallers(int i6, String str, Item item, String str2) {
            StackTraceElement[] stackTrace = Thread.currentThread().getStackTrace();
            StringBuilder sb2 = new StringBuilder();
            String str3 = null;
            if (i6 >= 0) {
                int i10 = 0;
                while (true) {
                    k.l(stackTrace, "callStack");
                    String caller = getCaller(stackTrace, i10);
                    if (caller != null) {
                        String strK = a.k(str, caller, ParserConstants.NEW_LINE);
                        if (i10 == 0) {
                            sb2.append(strK);
                            str3 = caller;
                        } else {
                            if (k.d(str2, PerformancePolicy.TRACE_ALL)) {
                                sb2.append(strK);
                                if ((item.getMainCaller().length() == 0) && isHoneySpacePackage(strK)) {
                                    item.setMainCaller(strK);
                                }
                            } else if (k.d(str2, PerformancePolicy.TRACE_SUMMARY)) {
                                if (str3 == null) {
                                    throw new IllegalStateException("Required value was null.".toString());
                                }
                                if (!areSamePackages(str3, caller)) {
                                    if (isHoneySpacePackage(caller)) {
                                        item.setMainCaller(strK);
                                        break;
                                    }
                                    if (item.getMainCaller().length() == 0) {
                                        item.setMainCaller(strK);
                                    }
                                }
                            }
                        }
                        if (i10 == i6) {
                            break;
                        }
                        i10++;
                    } else {
                        break;
                    }
                }
            }
            if (k.d(str2, PerformancePolicy.TRACE_SUMMARY)) {
                sb2.append(item.getMainCaller());
            }
            item.setStackTrace(sb2.toString());
            return str3;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final boolean isHoneySpacePackage(String str) {
            return n.h0(str, "com.honeyspace", false);
        }
    }

    public static final class Item {
        private String stackTrace;
        private long startTime = System.nanoTime();
        private String mainCaller = "";

        public final String getMainCaller() {
            return this.mainCaller;
        }

        public final String getStackTrace() {
            return this.stackTrace;
        }

        public final long getStartTime() {
            return this.startTime;
        }

        public final void setMainCaller(String str) {
            k.m(str, "<set-?>");
            this.mainCaller = str;
        }

        public final void setStackTrace(String str) {
            this.stackTrace = str;
        }

        public final void setStartTime(long j10) {
            this.startTime = j10;
        }
    }

    public final class ProxyHandler implements InvocationHandler {
        public ProxyHandler() {
        }

        @Override // java.lang.reflect.InvocationHandler
        public Object invoke(Object obj, Method method, Object[] objArr) {
            k.m(obj, "proxy");
            k.m(method, "method");
            k.m(objArr, "args");
            String name = method.getName();
            if (k.d(name, BinderChecker.ON_TRANSACTION_STARTED)) {
                if (BinderChecker.this.enabled && objArr.length == 3 && (objArr[0] instanceof IBinder) && (objArr[1] instanceof Integer) && (objArr[2] instanceof Integer)) {
                    return new Item();
                }
                return null;
            }
            if (k.d(name, BinderChecker.ON_TRANSACTION_ENDED) && ThreadUtil.isMainThread() && (objArr[0] instanceof Item)) {
                BinderChecker.sTraceBinderCallCount++;
                Object obj2 = objArr[0];
                k.k(obj2, "null cannot be cast to non-null type com.honeyspace.common.performance.BinderChecker.Item");
                Item item = (Item) obj2;
                long jNanoTime = System.nanoTime() - item.getStartTime();
                String callers = BinderChecker.Companion.getCallers(20, BinderChecker.LINE_PREFIX, item, BinderChecker.this.binderOption);
                if (!BinderChecker.this.isContainsAllowList(item.getMainCaller(), callers)) {
                    BinderChecker.this.collect(item.getMainCaller(), callers, jNanoTime);
                    LogTagBuildersKt.info(BinderChecker.this, "** " + (jNanoTime / 1000000) + "ms\n" + item.getStackTrace());
                }
            }
            return null;
        }
    }

    @Inject
    public BinderChecker(@ApplicationContext Context context) {
        k.m(context, "context");
        this.context = context;
        this.tag = "BinderChecker";
        this.collector = new HashMap<>();
        this.level = Level.LOG;
        this.binderOption = PerformancePolicy.TRACE_SUMMARY;
    }

    private final void addProxyTransactListener() throws IllegalAccessException, NoSuchMethodException, InstantiationException, ClassNotFoundException, InvocationTargetException {
        if (this.proxy != null) {
            return;
        }
        Class<?> cls = Class.forName(CLASS_BINDER);
        Object objNewInstance = cls.newInstance();
        Class<?> cls2 = Class.forName(CLASS_PROXY_TRANSACT_LISTENER);
        Class[] clsArr = {cls2};
        Method method = cls.getMethod(METHOD_SET_PROXY_TRANSACT_LISTENER, (Class[]) Arrays.copyOf(clsArr, 1));
        Object objNewProxyInstance = Proxy.newProxyInstance(cls2.getClassLoader(), clsArr, new ProxyHandler());
        this.proxy = objNewProxyInstance;
        method.invoke(objNewInstance, objNewProxyInstance);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void collect(String str, String str2, long j10) {
        if (!Companion.isHoneySpacePackage(str)) {
            if (str2 == null) {
                throw new IllegalStateException("lastCaller is null".toString());
            }
            str = str2;
        }
        String string = n.K0(str).toString();
        if (this.collector.get(string) == null) {
            this.collector.put(string, Long.valueOf(j10));
            return;
        }
        HashMap<String, Long> map = this.collector;
        Long l10 = map.get(string);
        if (l10 == null) {
            throw new IllegalStateException("Required value was null.".toString());
        }
        map.put(string, Long.valueOf(l10.longValue() + j10));
    }

    private final void dump() {
        if (this.enabled) {
            LinkedHashMap<String, Long> linkedHashMapSortMapByKey = sortMapByKey(this.collector);
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            for (Map.Entry<String, Long> entry : linkedHashMapSortMapByKey.entrySet()) {
                if (entry.getValue().longValue() / 1000000 > 0) {
                    linkedHashMap.put(entry.getKey(), entry.getValue());
                }
            }
            for (Map.Entry entry2 : linkedHashMap.entrySet()) {
                String str = (String) entry2.getKey();
                LogTagBuildersKt.info(this, (((Number) entry2.getValue()).longValue() / 1000000) + "ms " + str);
            }
            this.collector.clear();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:11:0x0011  */
    public final boolean isContainsAllowList(String str, String str2) {
        boolean z2;
        String[] strArr = this.allowList;
        if (strArr == null) {
            z2 = true;
        } else if (strArr.length == 0) {
            z2 = true;
        } else {
            z2 = false;
        }
        if (!z2) {
            if (!(str2 == null || str2.length() == 0)) {
                String[] strArr2 = this.allowList;
                k.j(strArr2);
                for (String str3 : strArr2) {
                    if (n.h0(str, str3, false) || n.h0(str2, str3, false)) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final LinkedHashMap<String, Long> sortMapByKey(Map<String, Long> map) {
        LinkedList<Map.Entry> linkedList = new LinkedList(map.entrySet());
        if (linkedList.size() > 1) {
            nm.k.w0(linkedList, new Comparator() { // from class: com.honeyspace.common.performance.BinderChecker$sortMapByKey$$inlined$sortByDescending$1
                @Override // java.util.Comparator
                public final int compare(T t10, T t11) {
                    return k.q((Long) ((Map.Entry) t11).getValue(), (Long) ((Map.Entry) t10).getValue());
                }
            });
        }
        LinkedHashMap<String, Long> linkedHashMap = new LinkedHashMap<>();
        for (Map.Entry entry : linkedList) {
            linkedHashMap.put(entry.getKey(), entry.getValue());
        }
        return linkedHashMap;
    }

    private final void updateAllowList() {
        String[] strArr = this.allowList;
        boolean z2 = true;
        if (strArr != null) {
            if (!(strArr.length == 0)) {
                z2 = false;
            }
        }
        if (z2) {
            this.allowList = this.context.getResources().getStringArray(R.array.binder_call_allow_list);
        }
    }

    public final void disable() {
        if (this.enabled) {
            dump();
            this.enabled = false;
        }
    }

    public final void enable(Level level, String str) throws IllegalAccessException, NoSuchMethodException, InstantiationException, ClassNotFoundException, InvocationTargetException {
        k.m(level, "level");
        k.m(str, "binderOption");
        this.level = level;
        this.binderOption = str;
        this.enabled = true;
        updateAllowList();
        addProxyTransactListener();
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }
}
