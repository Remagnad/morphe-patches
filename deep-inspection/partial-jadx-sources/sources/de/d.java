package de;

import android.content.res.Resources;
import android.util.SparseIntArray;
import android.view.View;
import androidx.databinding.DataBindingComponent;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.common.util.RangeMapperUtils;
import com.honeyspace.ui.honeypots.tasklist.presentation.DigitalWellBeing;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.sec.android.app.launcher.R;
import java.time.Duration;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f8763l;

    public d(DataBindingComponent dataBindingComponent, View view) {
        super(dataBindingComponent, view, (DigitalWellBeing) ViewDataBinding.mapBindings(dataBindingComponent, view, 1, (ViewDataBinding.IncludedLayouts) null, (SparseIntArray) null)[0]);
        this.f8763l = -1L;
        this.f8758e.setTag(null);
        setRootTag(view);
        invalidateAll();
    }

    @Override // de.c
    public final void c(Duration duration) {
        this.f8759h = duration;
        synchronized (this) {
            this.f8763l |= 8;
        }
        notifyPropertyChanged(19);
        super.requestRebind();
    }

    @Override // de.c
    public final void d(String str) {
        this.f8760i = str;
        synchronized (this) {
            this.f8763l |= 32;
        }
        notifyPropertyChanged(47);
        super.requestRebind();
    }

    @Override // de.c
    public final void e(TaskListViewModel taskListViewModel) {
        this.f8761j = taskListViewModel;
        synchronized (this) {
            this.f8763l |= 4;
        }
        notifyPropertyChanged(57);
        super.requestRebind();
    }

    /* JADX WARN: Code duplicated, block: B:33:0x006f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:34:0x0071  */
    /* JADX WARN: Code duplicated, block: B:35:0x0074  */
    /* JADX WARN: Code duplicated, block: B:37:0x0078 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:38:0x007a  */
    /* JADX WARN: Code duplicated, block: B:39:0x007d  */
    /* JADX WARN: Code duplicated, block: B:41:0x0082  */
    /* JADX WARN: Code duplicated, block: B:44:0x008c  */
    /* JADX WARN: Code duplicated, block: B:45:0x0091  */
    /* JADX WARN: Code duplicated, block: B:48:0x0098 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:49:0x009a  */
    /* JADX WARN: Code duplicated, block: B:50:0x009d  */
    /* JADX WARN: Code duplicated, block: B:52:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:54:0x00c6 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:55:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:56:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:57:0x00ef A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:58:0x00f1  */
    /* JADX WARN: Code duplicated, block: B:59:0x00f9  */
    /* JADX WARN: Code duplicated, block: B:63:0x0113  */
    /* JADX WARN: Code duplicated, block: B:66:0x0130  */
    /* JADX WARN: Code duplicated, block: B:68:0x014a  */
    /* JADX WARN: Code duplicated, block: B:75:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ViewDataBinding
    public final void executeBindings() {
        long j10;
        float fSafeUnbox;
        float fSafeUnbox2;
        long j11;
        boolean z2;
        long j12;
        final int iSafeUnbox;
        long j13;
        int i6;
        int minutes;
        Resources resources;
        String quantityString;
        long j14;
        synchronized (this) {
            j10 = this.f8763l;
            this.f8763l = 0L;
        }
        TaskListViewModel taskListViewModel = this.f8761j;
        Duration duration = this.f8759h;
        Integer num = this.f8762k;
        final String str = this.f8760i;
        if ((71 & j10) != 0) {
            if ((j10 & 69) != 0) {
                MutableLiveData mutableLiveData = taskListViewModel != null ? taskListViewModel.E : null;
                updateLiveDataRegistration(0, mutableLiveData);
                fSafeUnbox = ViewDataBinding.safeUnbox(mutableLiveData != null ? (Float) mutableLiveData.getValue() : null);
            } else {
                fSafeUnbox = 0.0f;
            }
            if ((j10 & 70) != 0) {
                MutableLiveData mutableLiveData2 = taskListViewModel != null ? taskListViewModel.C : null;
                updateLiveDataRegistration(1, mutableLiveData2);
                fSafeUnbox2 = ViewDataBinding.safeUnbox(mutableLiveData2 != null ? (Float) mutableLiveData2.getValue() : null);
            }
            j11 = j10 & 72;
            if (j11 != 0) {
                if (duration == null) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                if (j11 != 0) {
                    if (z2) {
                        j14 = 256;
                    } else {
                        j14 = 128;
                    }
                    j10 |= j14;
                }
            } else {
                z2 = false;
            }
            j12 = j10 & 112;
            if (j12 != 0) {
                iSafeUnbox = ViewDataBinding.safeUnbox(num);
            } else {
                iSafeUnbox = 0;
            }
            j13 = j10 & 72;
            if (j13 != 0) {
                duration = null;
            } else if (z2) {
                duration = Duration.ZERO;
            }
            if (j13 != 0) {
                hi.a.f1(this.f8758e, duration);
                DigitalWellBeing digitalWellBeing = this.f8758e;
                gi.k.m(digitalWellBeing, "digitalWellBeing");
                gi.k.m(duration, "duration");
                long hours = duration.toHours();
                i6 = (int) hours;
                minutes = (int) duration.minusHours(hours).toMinutes();
                resources = digitalWellBeing.getResources();
                if (i6 > 0) {
                    if (minutes == 0) {
                        quantityString = resources.getQuantityString(R.plurals.dwb_left_time_hour, i6, Integer.valueOf(i6));
                    } else {
                        quantityString = resources.getString(R.string.dwb_left_time_hour_with_minute, Integer.valueOf(i6), Integer.valueOf(minutes));
                    }
                } else if (minutes == 0) {
                    quantityString = resources.getString(R.string.dwb_left_time_less_than_one_minute);
                } else {
                    quantityString = resources.getQuantityString(R.plurals.dwb_left_time_minute, minutes, Integer.valueOf(minutes));
                }
                digitalWellBeing.setText(quantityString);
            }
            if ((j10 & 70) != 0) {
                DigitalWellBeing digitalWellBeing2 = this.f8758e;
                gi.k.m(digitalWellBeing2, "digitalWellBeing");
                digitalWellBeing2.setTranslationY(digitalWellBeing2.getHeight() * fSafeUnbox2);
                digitalWellBeing2.invalidateOutline();
            }
            if ((j10 & 69) != 0) {
                DigitalWellBeing digitalWellBeing3 = this.f8758e;
                gi.k.m(digitalWellBeing3, "digitalWellBeing");
                digitalWellBeing3.setCornerRadius(RangeMapperUtils.INSTANCE.mapRange(fSafeUnbox, digitalWellBeing3.getShrinkCornerRadius(), digitalWellBeing3.getFullCornerRadius()));
            }
            if (j12 != 0) {
                DigitalWellBeing digitalWellBeing4 = this.f8758e;
                gi.k.m(digitalWellBeing4, "digitalWellBeing");
                digitalWellBeing4.setOnClickListener(new View.OnClickListener() { // from class: ie.g
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        hi.a.a(view, iSafeUnbox, str);
                    }
                });
            }
        }
        fSafeUnbox = 0.0f;
        fSafeUnbox2 = 0.0f;
        j11 = j10 & 72;
        if (j11 != 0) {
            if (duration == null) {
                z2 = true;
            } else {
                z2 = false;
            }
            if (j11 != 0) {
                if (z2) {
                    j14 = 256;
                } else {
                    j14 = 128;
                }
                j10 |= j14;
            }
        } else {
            z2 = false;
        }
        j12 = j10 & 112;
        if (j12 != 0) {
            iSafeUnbox = ViewDataBinding.safeUnbox(num);
        } else {
            iSafeUnbox = 0;
        }
        j13 = j10 & 72;
        if (j13 != 0) {
            duration = null;
        } else if (z2) {
            duration = Duration.ZERO;
        }
        if (j13 != 0) {
            hi.a.f1(this.f8758e, duration);
            DigitalWellBeing digitalWellBeing5 = this.f8758e;
            gi.k.m(digitalWellBeing5, "digitalWellBeing");
            gi.k.m(duration, "duration");
            long hours2 = duration.toHours();
            i6 = (int) hours2;
            minutes = (int) duration.minusHours(hours2).toMinutes();
            resources = digitalWellBeing5.getResources();
            if (i6 > 0) {
                if (minutes == 0) {
                    quantityString = resources.getQuantityString(R.plurals.dwb_left_time_hour, i6, Integer.valueOf(i6));
                } else {
                    quantityString = resources.getString(R.string.dwb_left_time_hour_with_minute, Integer.valueOf(i6), Integer.valueOf(minutes));
                }
            } else if (minutes == 0) {
                quantityString = resources.getString(R.string.dwb_left_time_less_than_one_minute);
            } else {
                quantityString = resources.getQuantityString(R.plurals.dwb_left_time_minute, minutes, Integer.valueOf(minutes));
            }
            digitalWellBeing5.setText(quantityString);
        }
        if ((j10 & 70) != 0) {
            DigitalWellBeing digitalWellBeing6 = this.f8758e;
            gi.k.m(digitalWellBeing6, "digitalWellBeing");
            digitalWellBeing6.setTranslationY(digitalWellBeing6.getHeight() * fSafeUnbox2);
            digitalWellBeing6.invalidateOutline();
        }
        if ((j10 & 69) != 0) {
            DigitalWellBeing digitalWellBeing7 = this.f8758e;
            gi.k.m(digitalWellBeing7, "digitalWellBeing");
            digitalWellBeing7.setCornerRadius(RangeMapperUtils.INSTANCE.mapRange(fSafeUnbox, digitalWellBeing7.getShrinkCornerRadius(), digitalWellBeing7.getFullCornerRadius()));
        }
        if (j12 != 0) {
            DigitalWellBeing digitalWellBeing8 = this.f8758e;
            gi.k.m(digitalWellBeing8, "digitalWellBeing");
            digitalWellBeing8.setOnClickListener(new View.OnClickListener() { // from class: ie.g
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    hi.a.a(view, iSafeUnbox, str);
                }
            });
        }
    }

    @Override // de.c
    public final void f(Integer num) {
        this.f8762k = num;
        synchronized (this) {
            this.f8763l |= 16;
        }
        notifyPropertyChanged(63);
        super.requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean hasPendingBindings() {
        synchronized (this) {
            return this.f8763l != 0;
        }
    }

    @Override // androidx.databinding.ViewDataBinding
    public final void invalidateAll() {
        synchronized (this) {
            this.f8763l = 64L;
        }
        requestRebind();
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean onFieldChange(int i6, Object obj, int i10) {
        if (i6 == 0) {
            if (i10 != 0) {
                return false;
            }
            synchronized (this) {
                this.f8763l |= 1;
            }
            return true;
        }
        if (i6 != 1) {
            return false;
        }
        if (i10 != 0) {
            return false;
        }
        synchronized (this) {
            this.f8763l |= 2;
        }
        return true;
    }

    @Override // androidx.databinding.ViewDataBinding
    public final boolean setVariable(int i6, Object obj) {
        if (57 == i6) {
            e((TaskListViewModel) obj);
        } else if (19 == i6) {
            c((Duration) obj);
        } else if (63 == i6) {
            f((Integer) obj);
        } else {
            if (47 != i6) {
                return false;
            }
            d((String) obj);
        }
        return true;
    }
}
