package androidx.lifecycle;

import android.os.Binder;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Size;
import android.util.SizeF;
import android.util.SparseArray;
import gi.k;
import h3.c;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import nm.u;
import nm.x;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public final class SavedStateHandle {
    private static final String KEYS = "keys";
    private static final String VALUES = "values";
    private final Map<String, MutableStateFlow<Object>> flows;
    private final Map<String, SavingStateLiveData<?>> liveDatas;
    private final Map<String, Object> regular;
    private final c savedStateProvider;
    private final Map<String, c> savedStateProviders;
    public static final Companion Companion = new Companion(null);
    private static final Class<? extends Object>[] ACCEPTABLE_CLASSES = {Boolean.TYPE, boolean[].class, Double.TYPE, double[].class, Integer.TYPE, int[].class, Long.TYPE, long[].class, String.class, String[].class, Binder.class, Bundle.class, Byte.TYPE, byte[].class, Character.TYPE, char[].class, CharSequence.class, CharSequence[].class, ArrayList.class, Float.TYPE, float[].class, Parcelable.class, Parcelable[].class, Serializable.class, Short.TYPE, short[].class, SparseArray.class, Size.class, SizeF.class};

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final SavedStateHandle createHandle(Bundle bundle, Bundle bundle2) {
            if (bundle == null) {
                if (bundle2 == null) {
                    return new SavedStateHandle();
                }
                HashMap map = new HashMap();
                for (String str : bundle2.keySet()) {
                    k.l(str, "key");
                    map.put(str, bundle2.get(str));
                }
                return new SavedStateHandle(map);
            }
            ArrayList parcelableArrayList = bundle.getParcelableArrayList(SavedStateHandle.KEYS);
            ArrayList parcelableArrayList2 = bundle.getParcelableArrayList(SavedStateHandle.VALUES);
            if (!((parcelableArrayList == null || parcelableArrayList2 == null || parcelableArrayList.size() != parcelableArrayList2.size()) ? false : true)) {
                throw new IllegalStateException("Invalid bundle passed as restored state".toString());
            }
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            int size = parcelableArrayList.size();
            for (int i6 = 0; i6 < size; i6++) {
                Object obj = parcelableArrayList.get(i6);
                if (obj == null) {
                    throw new NullPointerException("null cannot be cast to non-null type kotlin.String");
                }
                linkedHashMap.put((String) obj, parcelableArrayList2.get(i6));
            }
            return new SavedStateHandle(linkedHashMap);
        }

        public final boolean validateValue(Object obj) {
            if (obj == null) {
                return true;
            }
            for (Class cls : SavedStateHandle.ACCEPTABLE_CLASSES) {
                k.j(cls);
                if (cls.isInstance(obj)) {
                    return true;
                }
            }
            return false;
        }
    }

    public SavedStateHandle(Map<String, ? extends Object> map) {
        k.m(map, "initialState");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        this.regular = linkedHashMap;
        this.savedStateProviders = new LinkedHashMap();
        this.liveDatas = new LinkedHashMap();
        this.flows = new LinkedHashMap();
        final int i6 = 0;
        this.savedStateProvider = new c(this) { // from class: androidx.lifecycle.b

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ SavedStateHandle f2285b;

            {
                this.f2285b = this;
            }

            @Override // h3.c
            public final Bundle saveState() {
                int i10 = i6;
                SavedStateHandle savedStateHandle = this.f2285b;
                switch (i10) {
                    case 0:
                        break;
                    default:
                        break;
                }
                return SavedStateHandle.m10savedStateProvider$lambda0(savedStateHandle);
            }
        };
        linkedHashMap.putAll(map);
    }

    public static final SavedStateHandle createHandle(Bundle bundle, Bundle bundle2) {
        return Companion.createHandle(bundle, bundle2);
    }

    private final <T> MutableLiveData<T> getLiveDataInternal(String str, boolean z2, T t10) {
        SavingStateLiveData<?> savingStateLiveData;
        SavingStateLiveData<?> savingStateLiveData2 = this.liveDatas.get(str);
        SavingStateLiveData<?> savingStateLiveData3 = savingStateLiveData2 instanceof MutableLiveData ? savingStateLiveData2 : null;
        if (savingStateLiveData3 != null) {
            return savingStateLiveData3;
        }
        if (this.regular.containsKey(str)) {
            savingStateLiveData = new SavingStateLiveData<>(this, str, this.regular.get(str));
        } else if (z2) {
            this.regular.put(str, t10);
            savingStateLiveData = new SavingStateLiveData<>(this, str, t10);
        } else {
            savingStateLiveData = new SavingStateLiveData<>(this, str);
        }
        this.liveDatas.put(str, savingStateLiveData);
        return savingStateLiveData;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: savedStateProvider$lambda-0, reason: not valid java name */
    public static final Bundle m10savedStateProvider$lambda0(SavedStateHandle savedStateHandle) {
        k.m(savedStateHandle, "this$0");
        for (Map.Entry entry : u.z0(savedStateHandle.savedStateProviders).entrySet()) {
            savedStateHandle.set((String) entry.getKey(), ((c) entry.getValue()).saveState());
        }
        Set<String> setKeySet = savedStateHandle.regular.keySet();
        ArrayList arrayList = new ArrayList(setKeySet.size());
        ArrayList arrayList2 = new ArrayList(arrayList.size());
        for (String str : setKeySet) {
            arrayList.add(str);
            arrayList2.add(savedStateHandle.regular.get(str));
        }
        return s.d(new mm.f(KEYS, arrayList), new mm.f(VALUES, arrayList2));
    }

    public final void clearSavedStateProvider(String str) {
        k.m(str, "key");
        this.savedStateProviders.remove(str);
    }

    public final boolean contains(String str) {
        k.m(str, "key");
        return this.regular.containsKey(str);
    }

    public final <T> T get(String str) {
        k.m(str, "key");
        return (T) this.regular.get(str);
    }

    public final <T> MutableLiveData<T> getLiveData(String str) {
        k.m(str, "key");
        return getLiveDataInternal(str, false, null);
    }

    public final <T> StateFlow<T> getStateFlow(String str, T t10) {
        k.m(str, "key");
        Map<String, MutableStateFlow<Object>> map = this.flows;
        MutableStateFlow<Object> MutableStateFlow = map.get(str);
        if (MutableStateFlow == null) {
            if (!this.regular.containsKey(str)) {
                this.regular.put(str, t10);
            }
            MutableStateFlow = StateFlowKt.MutableStateFlow(this.regular.get(str));
            this.flows.put(str, MutableStateFlow);
            map.put(str, MutableStateFlow);
        }
        return FlowKt.asStateFlow(MutableStateFlow);
    }

    public final Set<String> keys() {
        return x.x0(x.x0(this.regular.keySet(), this.savedStateProviders.keySet()), this.liveDatas.keySet());
    }

    public final <T> T remove(String str) {
        k.m(str, "key");
        T t10 = (T) this.regular.remove(str);
        SavingStateLiveData<?> savingStateLiveDataRemove = this.liveDatas.remove(str);
        if (savingStateLiveDataRemove != null) {
            savingStateLiveDataRemove.detach();
        }
        this.flows.remove(str);
        return t10;
    }

    public final c savedStateProvider() {
        return this.savedStateProvider;
    }

    public final <T> void set(String str, T t10) {
        k.m(str, "key");
        if (!Companion.validateValue(t10)) {
            StringBuilder sb2 = new StringBuilder("Can't put value with type ");
            k.j(t10);
            sb2.append(t10.getClass());
            sb2.append(" into saved state");
            throw new IllegalArgumentException(sb2.toString());
        }
        SavingStateLiveData<?> savingStateLiveData = this.liveDatas.get(str);
        SavingStateLiveData<?> savingStateLiveData2 = savingStateLiveData instanceof MutableLiveData ? savingStateLiveData : null;
        if (savingStateLiveData2 != null) {
            savingStateLiveData2.setValue(t10);
        } else {
            this.regular.put(str, t10);
        }
        MutableStateFlow<Object> mutableStateFlow = this.flows.get(str);
        if (mutableStateFlow == null) {
            return;
        }
        mutableStateFlow.setValue(t10);
    }

    public final void setSavedStateProvider(String str, c cVar) {
        k.m(str, "key");
        k.m(cVar, "provider");
        this.savedStateProviders.put(str, cVar);
    }

    public final <T> MutableLiveData<T> getLiveData(String str, T t10) {
        k.m(str, "key");
        return getLiveDataInternal(str, true, t10);
    }

    public static final class SavingStateLiveData<T> extends MutableLiveData<T> {
        private SavedStateHandle handle;
        private String key;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public SavingStateLiveData(SavedStateHandle savedStateHandle, String str, T t10) {
            super(t10);
            k.m(str, "key");
            this.key = str;
            this.handle = savedStateHandle;
        }

        public final void detach() {
            this.handle = null;
        }

        @Override // androidx.lifecycle.MutableLiveData, androidx.lifecycle.LiveData
        public void setValue(T t10) {
            SavedStateHandle savedStateHandle = this.handle;
            if (savedStateHandle != null) {
                savedStateHandle.regular.put(this.key, t10);
                MutableStateFlow mutableStateFlow = (MutableStateFlow) savedStateHandle.flows.get(this.key);
                if (mutableStateFlow != null) {
                    mutableStateFlow.setValue(t10);
                }
            }
            super.setValue(t10);
        }

        public SavingStateLiveData(SavedStateHandle savedStateHandle, String str) {
            k.m(str, "key");
            this.key = str;
            this.handle = savedStateHandle;
        }
    }

    public SavedStateHandle() {
        this.regular = new LinkedHashMap();
        this.savedStateProviders = new LinkedHashMap();
        this.liveDatas = new LinkedHashMap();
        this.flows = new LinkedHashMap();
        final int i6 = 1;
        this.savedStateProvider = new c(this) { // from class: androidx.lifecycle.b

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ SavedStateHandle f2285b;

            {
                this.f2285b = this;
            }

            @Override // h3.c
            public final Bundle saveState() {
                int i10 = i6;
                SavedStateHandle savedStateHandle = this.f2285b;
                switch (i10) {
                    case 0:
                        break;
                    default:
                        break;
                }
                return SavedStateHandle.m10savedStateProvider$lambda0(savedStateHandle);
            }
        };
    }
}
