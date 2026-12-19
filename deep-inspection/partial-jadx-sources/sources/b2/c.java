package b2;

import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.RectF;
import android.graphics.Shader;
import android.view.Display;
import android.widget.Toast;
import androidx.picker.loader.select.SelectableItem;
import c9.i0;
import c9.x;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.taskScene.BottomType;
import com.honeyspace.ui.common.taskScene.FitType;
import com.honeyspace.ui.common.taskScene.HorizontalType;
import com.honeyspace.ui.common.taskScene.LeftType;
import com.honeyspace.ui.common.taskScene.RightType;
import com.honeyspace.ui.common.taskScene.SceneBoundInfo;
import com.honeyspace.ui.common.taskScene.SceneStateInfo;
import com.honeyspace.ui.common.taskScene.SceneType;
import com.honeyspace.ui.common.taskScene.SingleType;
import com.honeyspace.ui.common.taskScene.TaskSceneDataKt;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import com.honeyspace.ui.common.taskScene.TaskSceneViewKt;
import com.honeyspace.ui.common.taskScene.TopType;
import com.honeyspace.ui.common.taskScene.VerticalType;
import com.honeyspace.ui.common.util.PercentRatio;
import com.honeyspace.ui.common.util.SplitBounds;
import com.honeyspace.ui.common.util.SplitBoundsKt;
import com.sec.android.app.launcher.R;
import f9.y1;
import fc.o;
import java.io.File;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.jvm.internal.k;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import mm.j;
import mm.n;
import s9.j0;

/* JADX INFO: loaded from: classes.dex */
public final class c extends k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3623e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f3624h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f3625i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f3626j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Object f3627k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(Object obj, Object obj2, Object obj3, Object obj4, int i6) {
        super(1);
        this.f3623e = i6;
        this.f3624h = obj;
        this.f3625i = obj2;
        this.f3626j = obj3;
        this.f3627k = obj4;
    }

    /* JADX WARN: Code duplicated, block: B:102:0x02aa A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:103:0x02ac  */
    /* JADX WARN: Code duplicated, block: B:106:0x02b7  */
    /* JADX WARN: Code duplicated, block: B:132:0x0570  */
    /* JADX WARN: Code duplicated, block: B:79:0x0266  */
    /* JADX WARN: Code duplicated, block: B:81:0x026e  */
    /* JADX WARN: Code duplicated, block: B:82:0x0270  */
    /* JADX WARN: Code duplicated, block: B:84:0x0273  */
    /* JADX WARN: Code duplicated, block: B:86:0x027b  */
    /* JADX WARN: Code duplicated, block: B:87:0x027d  */
    /* JADX WARN: Code duplicated, block: B:89:0x0280  */
    /* JADX WARN: Code duplicated, block: B:90:0x0283  */
    /* JADX WARN: Code duplicated, block: B:91:0x0285  */
    /* JADX WARN: Code duplicated, block: B:94:0x0290 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:95:0x0292  */
    /* JADX WARN: Code duplicated, block: B:98:0x029d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:99:0x029f  */
    @Override // um.c
    public final Object invoke(Object obj) {
        boolean z2;
        SceneType sceneType;
        boolean z3;
        Paint paint;
        n nVar = n.f17980a;
        int i6 = this.f3623e;
        Object obj2 = this.f3627k;
        Object obj3 = this.f3626j;
        Object obj4 = this.f3624h;
        Object obj5 = this.f3625i;
        Bitmap bitmap = null;
        switch (i6) {
            case 0:
                boolean zBooleanValue = ((Boolean) obj).booleanValue();
                if (zBooleanValue) {
                    HashSet hashSet = ((d) obj4).f3629b;
                    if (hashSet == null) {
                        gi.k.Z("selectedSet");
                        throw null;
                    }
                    hashSet.add(((p2.c) obj5).f());
                } else {
                    HashSet hashSet2 = ((d) obj4).f3629b;
                    if (hashSet2 == null) {
                        gi.k.Z("selectedSet");
                        throw null;
                    }
                    hashSet2.remove(((p2.c) obj5).f());
                }
                ((SelectableItem) obj3).setValueSilence(Boolean.valueOf(zBooleanValue));
                d dVar = (d) obj4;
                for (mm.f fVar : (List) obj2) {
                    p2.c cVar = (p2.c) fVar.f17966e;
                    SelectableItem selectableItem = (SelectableItem) fVar.f17967h;
                    if (!cVar.j() || !cVar.g()) {
                        HashSet hashSet3 = dVar.f3629b;
                        if (hashSet3 == null) {
                            gi.k.Z("selectedSet");
                            throw null;
                        }
                        cVar.f19586f.setValueSilence(Boolean.valueOf((hashSet3.size() >= dVar.f3628a) && !selectableItem.isSelected()));
                    }
                }
                return nVar;
            case 1:
                Map map = (Map) obj;
                gi.k.m(map, "permissionResult");
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                for (Map.Entry entry : map.entrySet()) {
                    if (!((Boolean) entry.getValue()).booleanValue()) {
                        linkedHashMap.put(entry.getKey(), entry.getValue());
                    }
                }
                if (linkedHashMap.isEmpty()) {
                    Context context = (Context) obj3;
                    for (x xVar : ((i0) obj4).f4215l) {
                        if (!new File(xVar.f4281a).isDirectory() || !Files.list(Paths.get(xVar.f4281a, new String[0])).findAny().isPresent()) {
                            android.support.v4.media.e.y("launchIntent: not exist ", xVar.f4281a, "Content");
                            Toast.makeText(context, xVar.f4282b, 0).show();
                        }
                    }
                    s9.e eVar = (s9.e) obj5;
                    eVar.b();
                    BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain()), null, null, new j0((Intent) obj2, context, eVar, null), 3, null);
                } else {
                    android.support.v4.media.e.y("launchIntent: permission denied ", ((i0) obj4).d(), "Content");
                }
                return nVar;
            default:
                List list = (List) obj;
                gi.k.m(list, "taskThumbnailData");
                cc.f fVar2 = (cc.f) obj4;
                o oVar = (o) obj5;
                LogTagBuildersKt.info(fVar2, "setSceneData: tasks = " + oVar.f11021a);
                z zVar = (z) obj3;
                Display display = fVar2.f4509e.getDisplay();
                Integer numValueOf = Integer.valueOf(display != null ? display.getRotation() : 0);
                Context context2 = fVar2.f4509e;
                Integer numValueOf2 = Integer.valueOf(context2.getResources().getConfiguration().orientation);
                Resources resources = (Resources) obj2;
                List<Task> list2 = oVar.f11021a;
                gi.k.m(list2, "tasks");
                SplitBounds splitBounds = oVar.f11022b;
                gi.k.m(splitBounds, "splitBounds");
                gi.k.m(resources, "res");
                if (TaskSceneExtensionKt.readyToCreateSceneType(TaskSceneDataKt.getThumbnail(list), list2)) {
                    float dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.preview_window_preview_width);
                    float dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.preview_window_preview_height);
                    float f10 = dimensionPixelSize / dimensionPixelSize2;
                    new ArrayList().addAll(TaskSceneDataKt.getAppearance(list));
                    new ArrayList().addAll(TaskSceneDataKt.isRealSnapshot(list));
                    int deltaRotation = TaskSceneExtensionKt.getDeltaRotation(TaskSceneExtensionKt.isLargeDisplay(context2), numValueOf.intValue(), TaskSceneDataKt.getRotation(list).get(0).intValue());
                    SceneBoundInfo sceneBoundInfoSwap = new SceneBoundInfo(splitBounds.getSceneRatio(), splitBounds.getDividerRatio()).swap(TaskSceneExtensionKt.isOrthogonal(deltaRotation));
                    List<Integer> windowingMode = TaskSceneDataKt.getWindowingMode(list);
                    PercentRatio dividerRatio = sceneBoundInfoSwap.getDividerRatio();
                    boolean appsStackedVertically = splitBounds.getAppsStackedVertically();
                    int cellPosition = splitBounds.getCellPosition();
                    LogTagBuildersKt.info(fVar2, "windowingMode = " + windowingMode);
                    if (windowingMode.size() == 1) {
                        sceneType = SingleType.INSTANCE;
                    } else if (!(dividerRatio.getVertical() == 0.0f)) {
                        if (dividerRatio.getVertical() == 0.0f) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                        if (z2) {
                            if (dividerRatio.getHorizontal() == 0.0f) {
                                z3 = true;
                            } else {
                                z3 = false;
                            }
                            if (z3) {
                                sceneType = VerticalType.INSTANCE;
                            } else if (!appsStackedVertically) {
                                if (!appsStackedVertically) {
                                    if (!appsStackedVertically) {
                                        if (appsStackedVertically) {
                                            sceneType = SingleType.INSTANCE;
                                        } else {
                                            sceneType = SingleType.INSTANCE;
                                        }
                                    } else if (appsStackedVertically) {
                                        sceneType = SingleType.INSTANCE;
                                    } else {
                                        sceneType = SingleType.INSTANCE;
                                    }
                                } else if (!appsStackedVertically) {
                                    if (appsStackedVertically) {
                                        sceneType = SingleType.INSTANCE;
                                    } else {
                                        sceneType = SingleType.INSTANCE;
                                    }
                                } else if (appsStackedVertically) {
                                    sceneType = SingleType.INSTANCE;
                                } else {
                                    sceneType = SingleType.INSTANCE;
                                }
                            } else if (!appsStackedVertically) {
                                if (!appsStackedVertically) {
                                    if (appsStackedVertically) {
                                        sceneType = SingleType.INSTANCE;
                                    } else {
                                        sceneType = SingleType.INSTANCE;
                                    }
                                } else if (appsStackedVertically) {
                                    sceneType = SingleType.INSTANCE;
                                } else {
                                    sceneType = SingleType.INSTANCE;
                                }
                            } else if (!appsStackedVertically) {
                                if (appsStackedVertically) {
                                    sceneType = SingleType.INSTANCE;
                                } else {
                                    sceneType = SingleType.INSTANCE;
                                }
                            } else if (appsStackedVertically) {
                                sceneType = SingleType.INSTANCE;
                            } else {
                                sceneType = SingleType.INSTANCE;
                            }
                        } else if (!appsStackedVertically && SplitBoundsKt.hasPosition(cellPosition, 32)) {
                            sceneType = LeftType.INSTANCE;
                        } else if (!appsStackedVertically && SplitBoundsKt.hasPosition(cellPosition, 64)) {
                            sceneType = TopType.INSTANCE;
                        } else if (!appsStackedVertically && SplitBoundsKt.hasPosition(cellPosition, 8)) {
                            sceneType = RightType.INSTANCE;
                        } else if (appsStackedVertically || !SplitBoundsKt.hasPosition(cellPosition, 16)) {
                            sceneType = SingleType.INSTANCE;
                        } else {
                            sceneType = BottomType.INSTANCE;
                        }
                    } else if (dividerRatio.getHorizontal() == 0.0f) {
                        if (dividerRatio.getVertical() == 0.0f) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                        if (z2) {
                            if (dividerRatio.getHorizontal() == 0.0f) {
                                z3 = true;
                            } else {
                                z3 = false;
                            }
                            if (z3) {
                                sceneType = VerticalType.INSTANCE;
                            } else if (!appsStackedVertically) {
                                if (!appsStackedVertically) {
                                    if (!appsStackedVertically) {
                                        if (appsStackedVertically) {
                                            sceneType = SingleType.INSTANCE;
                                        } else {
                                            sceneType = SingleType.INSTANCE;
                                        }
                                    } else if (appsStackedVertically) {
                                        sceneType = SingleType.INSTANCE;
                                    } else {
                                        sceneType = SingleType.INSTANCE;
                                    }
                                } else if (!appsStackedVertically) {
                                    if (appsStackedVertically) {
                                        sceneType = SingleType.INSTANCE;
                                    } else {
                                        sceneType = SingleType.INSTANCE;
                                    }
                                } else if (appsStackedVertically) {
                                    sceneType = SingleType.INSTANCE;
                                } else {
                                    sceneType = SingleType.INSTANCE;
                                }
                            } else if (!appsStackedVertically) {
                                if (!appsStackedVertically) {
                                    if (appsStackedVertically) {
                                        sceneType = SingleType.INSTANCE;
                                    } else {
                                        sceneType = SingleType.INSTANCE;
                                    }
                                } else if (appsStackedVertically) {
                                    sceneType = SingleType.INSTANCE;
                                } else {
                                    sceneType = SingleType.INSTANCE;
                                }
                            } else if (!appsStackedVertically) {
                                if (appsStackedVertically) {
                                    sceneType = SingleType.INSTANCE;
                                } else {
                                    sceneType = SingleType.INSTANCE;
                                }
                            } else if (appsStackedVertically) {
                                sceneType = SingleType.INSTANCE;
                            } else {
                                sceneType = SingleType.INSTANCE;
                            }
                        } else if (!appsStackedVertically) {
                            if (!appsStackedVertically) {
                                if (!appsStackedVertically) {
                                    if (appsStackedVertically) {
                                        sceneType = SingleType.INSTANCE;
                                    } else {
                                        sceneType = SingleType.INSTANCE;
                                    }
                                } else if (appsStackedVertically) {
                                    sceneType = SingleType.INSTANCE;
                                } else {
                                    sceneType = SingleType.INSTANCE;
                                }
                            } else if (!appsStackedVertically) {
                                if (appsStackedVertically) {
                                    sceneType = SingleType.INSTANCE;
                                } else {
                                    sceneType = SingleType.INSTANCE;
                                }
                            } else if (appsStackedVertically) {
                                sceneType = SingleType.INSTANCE;
                            } else {
                                sceneType = SingleType.INSTANCE;
                            }
                        } else if (!appsStackedVertically) {
                            if (!appsStackedVertically) {
                                if (appsStackedVertically) {
                                    sceneType = SingleType.INSTANCE;
                                } else {
                                    sceneType = SingleType.INSTANCE;
                                }
                            } else if (appsStackedVertically) {
                                sceneType = SingleType.INSTANCE;
                            } else {
                                sceneType = SingleType.INSTANCE;
                            }
                        } else if (!appsStackedVertically) {
                            if (appsStackedVertically) {
                                sceneType = SingleType.INSTANCE;
                            } else {
                                sceneType = SingleType.INSTANCE;
                            }
                        } else if (appsStackedVertically) {
                            sceneType = SingleType.INSTANCE;
                        } else {
                            sceneType = SingleType.INSTANCE;
                        }
                    } else {
                        sceneType = HorizontalType.INSTANCE;
                    }
                    int iIntValue = numValueOf2.intValue();
                    int size = list.size();
                    ArrayList arrayList = new ArrayList(size);
                    for (int i10 = 0; i10 < size; i10++) {
                        arrayList.add(Boolean.FALSE);
                    }
                    List<FitType> fitType = TaskSceneExtensionKt.getFitType(list, true, iIntValue, true, arrayList);
                    List<Float> fitScale = TaskSceneExtensionKt.getFitScale(list, ModelFeature.Companion.isTabletModel(), true, numValueOf2.intValue(), true);
                    LogTagBuildersKt.info(fVar2, "deltaRotation = " + deltaRotation + ", sceneType = " + sceneType + " \nsceneBoundInfo = " + sceneBoundInfoSwap);
                    j jVar = fVar2.f4511i;
                    RectF rectF = new RectF(((WindowBounds) jVar.getValue()).getBounds());
                    RectF rectF2 = TaskSceneExtensionKt.toRectF(((WindowBounds) jVar.getValue()).getInsetsIgnoreCutout());
                    RectF size2 = TaskSceneExtensionKt.setSize(new RectF(), dimensionPixelSize, dimensionPixelSize);
                    PointF pointF = new PointF(0.0f, 0.0f);
                    RectF size3 = TaskSceneExtensionKt.setSize(new RectF(), dimensionPixelSize, dimensionPixelSize);
                    PointF pointF2 = new PointF(1.0f, 1.0f);
                    y1 y1Var = y1.f10803z;
                    mm.f fVar3 = new mm.f(Float.valueOf(0.0f), Float.valueOf(0.0f));
                    Float fValueOf = Float.valueOf(1.0f);
                    Float fValueOf2 = Float.valueOf(1.0f);
                    List<RectF> bitmapSize = TaskSceneExtensionKt.getBitmapSize(TaskSceneDataKt.getThumbnail(list), TaskSceneExtensionKt.isOrthogonal(deltaRotation));
                    boolean zHasStage = TaskSceneExtensionKt.hasStage(TaskSceneDataKt.getWindowingMode(list));
                    SceneBoundInfo fullSceneBoundInfo = TaskSceneExtensionKt.getFullSceneBoundInfo(zHasStage, sceneBoundInfoSwap, sceneType, rectF, rectF2);
                    SceneBoundInfo shrinkSceneBoundInfo = TaskSceneExtensionKt.getShrinkSceneBoundInfo(zHasStage, sceneBoundInfoSwap, sceneType, rectF, rectF2);
                    List<RectF> listInset = TaskSceneExtensionKt.inset(bitmapSize, TaskSceneExtensionKt.scale(TaskSceneExtensionKt.rotate(TaskSceneDataKt.getInsets(list), deltaRotation), TaskSceneDataKt.getScale(list)));
                    List<? extends RectF> listSplitQuarter = TaskSceneExtensionKt.splitQuarter(TaskSceneExtensionKt.inset(rectF, rectF2), shrinkSceneBoundInfo);
                    List<RectF> listSplitQuarter2 = TaskSceneExtensionKt.splitQuarter(rectF, fullSceneBoundInfo);
                    List srcShrinkCropBounds$default = TaskSceneViewKt.getSrcShrinkCropBounds$default(listInset, TaskSceneExtensionKt.getRatio(TaskSceneExtensionKt.scaleSize(sceneType.getSplitRegion(listSplitQuarter), pointF2)), fitType, 0, 8, null);
                    List srcFullCropBounds$default = TaskSceneViewKt.getSrcFullCropBounds$default(bitmapSize, listSplitQuarter, listSplitQuarter2, zHasStage, sceneType, fitType, 0, 64, null);
                    List<RectF> destShrinkCropBounds = TaskSceneViewKt.getDestShrinkCropBounds(size2, shrinkSceneBoundInfo, sceneType, TaskSceneExtensionKt.getRatio(listInset), fitType, fitScale);
                    RectF rectFInset = TaskSceneExtensionKt.inset(rectF, rectF2);
                    RectF rectFInset2 = TaskSceneExtensionKt.inset(size2, TaskSceneExtensionKt.scale(TaskSceneExtensionKt.scaling(rectF2, pointF), rectFInset.width() / rectF.width(), rectFInset.height() / rectF.height()));
                    List<RectF> destFullCropBounds = TaskSceneViewKt.getDestFullCropBounds(size2, rectFInset2, shrinkSceneBoundInfo, fullSceneBoundInfo, TaskSceneExtensionKt.scaling(TaskSceneExtensionKt.getRatio(bitmapSize), TaskSceneExtensionKt.getRatio(size3) / TaskSceneExtensionKt.getRatio(rectF)), zHasStage, sceneType, fitType, fitScale);
                    List<RectF> splitRegion = sceneType.getSplitRegion(TaskSceneExtensionKt.splitQuarter(size2, shrinkSceneBoundInfo));
                    List<RectF> launchDestBounds = TaskSceneExtensionKt.getLaunchDestBounds(zHasStage, listSplitQuarter, listSplitQuarter2, sceneType);
                    List<RectF> launchClipInsets = TaskSceneExtensionKt.getLaunchClipInsets(bitmapSize, srcShrinkCropBounds$default);
                    List<RectF> splitRegion2 = sceneType.getSplitRegion(TaskSceneExtensionKt.splitQuarter(size2, shrinkSceneBoundInfo));
                    List<RectF> destFullBgCropBounds = TaskSceneViewKt.getDestFullBgCropBounds(size2, rectFInset2, shrinkSceneBoundInfo, fullSceneBoundInfo, zHasStage, sceneType);
                    RectF rectF3 = (RectF) TaskSceneExtensionKt.getFirst(zHasStage, size2, new RectF());
                    List list3 = (List) TaskSceneExtensionKt.ifElse(zHasStage, new i1.a(18, sceneType, fVar3), new cc.d(list));
                    Iterator it = srcShrinkCropBounds$default.iterator();
                    while (it.hasNext()) {
                        ((RectF) it.next()).inset(1.0f, 1.0f);
                    }
                    Iterator<T> it2 = splitRegion2.iterator();
                    while (it2.hasNext()) {
                        ((RectF) it2.next()).inset(1.0f, 1.0f);
                    }
                    SceneStateInfo sceneStateInfo = new SceneStateInfo(splitRegion, launchDestBounds, launchClipInsets, srcShrinkCropBounds$default, srcFullCropBounds$default, destShrinkCropBounds, destFullCropBounds, splitRegion2, destFullBgCropBounds, rectF3, y1Var, list3, 0.0f, fValueOf.floatValue(), fValueOf2.floatValue());
                    LogTagBuildersKt.info(fVar2, "sceneStateInfo = " + sceneStateInfo);
                    ArrayList arrayList2 = new ArrayList();
                    arrayList2.clear();
                    int i11 = 0;
                    arrayList2.addAll(TaskSceneExtensionKt.getRotateMatrix(deltaRotation, TaskSceneExtensionKt.getBitmapSize(TaskSceneDataKt.getThumbnail(list), false)));
                    ArrayList arrayList3 = new ArrayList();
                    arrayList3.clear();
                    List<Bitmap> thumbnail = TaskSceneDataKt.getThumbnail(list);
                    ArrayList arrayList4 = new ArrayList(cn.n.u0(list2, 10));
                    Iterator it3 = list2.iterator();
                    while (it3.hasNext()) {
                        arrayList4.add(Boolean.valueOf(((Task) it3.next()).isLocked));
                    }
                    gi.k.m(thumbnail, "<this>");
                    ArrayList arrayList5 = new ArrayList(cn.n.u0(thumbnail, 10));
                    for (Object obj6 : thumbnail) {
                        int i12 = i11 + 1;
                        if (i11 < 0) {
                            uh.a.k0();
                            throw null;
                        }
                        Bitmap bitmap2 = (Bitmap) obj6;
                        if (bitmap2 != null) {
                            bitmap2.prepareToDraw();
                            paint = new Paint(1);
                            Bitmap bitmapCopy = bitmap2.copy(Bitmap.Config.ARGB_8888, true);
                            Shader.TileMode tileMode = Shader.TileMode.CLAMP;
                            paint.setShader(new BitmapShader(bitmapCopy, tileMode, tileMode));
                            if (((Boolean) arrayList4.get(i11)).booleanValue()) {
                                paint = null;
                            }
                        } else {
                            paint = null;
                        }
                        arrayList5.add(paint);
                        i11 = i12;
                    }
                    arrayList3.addAll(arrayList5);
                    ArrayList arrayList6 = new ArrayList();
                    arrayList6.clear();
                    ArrayList arrayList7 = new ArrayList(cn.n.u0(list2, 10));
                    Iterator it4 = list2.iterator();
                    while (it4.hasNext()) {
                        arrayList7.add(Integer.valueOf(((Task) it4.next()).colorBackground | TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR));
                    }
                    ArrayList arrayList8 = new ArrayList(cn.n.u0(list2, 10));
                    for (Task task : list2) {
                        arrayList8.add(Integer.valueOf(context2.getResources().getColor(com.honeyspace.ui.common.R.color.task_scene_freeform_background_color, null)));
                    }
                    arrayList6.addAll(TaskSceneExtensionKt.getBackgroundPaints(sceneType.getSceneBackgroundColor(arrayList7, arrayList8)));
                    Paint paint2 = new Paint(1);
                    paint2.setColor(context2.getColor(com.honeyspace.ui.common.R.color.split_divider_background));
                    Paint paint3 = !sceneStateInfo.getDestStageCropBounds().isEmpty() ? paint2 : null;
                    Bitmap bitmapCreateBitmap = Bitmap.createBitmap((int) dimensionPixelSize, (int) dimensionPixelSize2, Bitmap.Config.ARGB_8888);
                    gi.k.l(bitmapCreateBitmap, "createBitmap(\n          …onfig.ARGB_8888\n        )");
                    Canvas canvas = new Canvas(bitmapCreateBitmap);
                    if (paint3 != null) {
                        paint3.setAlpha(sceneStateInfo.getAlpha(f10));
                        TaskSceneExtensionKt.drawPath$default(paint3, canvas, sceneStateInfo.getDestStageCropBounds(), sceneStateInfo.getCornerRadius(f10), (Matrix) null, 8, (Object) null);
                    }
                    TaskSceneExtensionKt.drawPath$default(arrayList6, canvas, sceneStateInfo.getDestBgCropBounds(f10), sceneStateInfo.getCornerRadius(f10), (Matrix) null, 8, (Object) null);
                    TaskSceneExtensionKt.drawPath$default(TaskSceneExtensionKt.setLocalMatrix(arrayList3, sceneStateInfo.getPositionMatrix(f10), arrayList2), canvas, sceneStateInfo.getDestCropBounds(f10), sceneStateInfo.getCornerRadius(f10), (Matrix) null, 8, (Object) null);
                    zVar = zVar;
                    bitmap = bitmapCreateBitmap;
                }
                zVar.f16619e = bitmap;
                return nVar;
        }
    }
}
