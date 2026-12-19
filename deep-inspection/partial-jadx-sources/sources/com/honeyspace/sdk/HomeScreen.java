package com.honeyspace.sdk;

import android.content.res.Resources;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public abstract class HomeScreen implements HoneyState {
    private final float capturedBlurFactor;
    private final HoneyScreen.Name name;
    private final HoneyState reapplyState;
    private final HoneyState stateToBack;
    private final boolean supportWhiteBg;

    public static final class AddWidget extends HomeScreen implements AddWidgetMode {
        public static final AddWidget INSTANCE;
        private static final HoneyState reapplyState;

        static {
            AddWidget addWidget = new AddWidget();
            INSTANCE = addWidget;
            reapplyState = addWidget;
        }

        private AddWidget() {
            super(null, null, null, 7, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public HoneyState getReapplyState() {
            return reapplyState;
        }
    }

    public static final class AddWidgetFolder extends HomeScreen implements AddWidgetMode {
        public static final AddWidgetFolder INSTANCE;
        private static final HoneyState reapplyState;
        private static final boolean supportWhiteBg = false;

        static {
            AddWidgetFolder addWidgetFolder = new AddWidgetFolder();
            INSTANCE = addWidgetFolder;
            reapplyState = addWidgetFolder;
        }

        /* JADX WARN: Illegal instructions before constructor call */
        private AddWidgetFolder() {
            OpenFolder openFolder = OpenFolder.INSTANCE;
            super(null, openFolder, openFolder, 1, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public HoneyState getReapplyState() {
            return reapplyState;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public boolean getSupportWhiteBg() {
            return supportWhiteBg;
        }
    }

    public static final class AddWidgetPopupFolder extends HomeScreen implements AddWidgetMode, PopupFolderMode, FolderMode {
        public static final AddWidgetPopupFolder INSTANCE = new AddWidgetPopupFolder();
        private static final Normal reapplyState = Normal.INSTANCE;

        private AddWidgetPopupFolder() {
            super(null, OpenPopupFolder.INSTANCE, null, 5, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public Normal getReapplyState() {
            return reapplyState;
        }
    }

    public static final class AppPicker extends HomeScreen {
        public static final AppPicker INSTANCE = new AppPicker();
        private static final boolean needToUpdateDimColor = false;

        private AppPicker() {
            super(null, null, null, 7, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getBlurFactor(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            if (BackgroundUtils.DefaultImpls.useHomeUpBlurFactor$default(backgroundUtils, null, 1, null)) {
                return 0.5f * backgroundUtils.getHomeUpBlurFactor();
            }
            return 0.5f;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public boolean getNeedToUpdateDimColor() {
            return needToUpdateDimColor;
        }
    }

    public static final class ApplicationLaunch extends HomeScreen {
        public static final ApplicationLaunch INSTANCE = new ApplicationLaunch();

        private ApplicationLaunch() {
            super(null, null, null, 7, null);
        }
    }

    public static final class CreateStackWidgetList extends HomeScreen implements WidgetListMode {
        public static final CreateStackWidgetList INSTANCE;
        private static final float capturedBlurFactor;
        private static final HoneyState reapplyState;
        private static final boolean supportWhiteBg = false;

        static {
            CreateStackWidgetList createStackWidgetList = new CreateStackWidgetList();
            INSTANCE = createStackWidgetList;
            reapplyState = createStackWidgetList;
            capturedBlurFactor = 1.0f;
        }

        private CreateStackWidgetList() {
            super(null, null, null, 7, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getBlurFactor(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            if (BackgroundUtils.DefaultImpls.useHomeUpBlurFactor$default(backgroundUtils, null, 1, null)) {
                return backgroundUtils.getHomeUpBlurFactor();
            }
            return 1.0f;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getCapturedBlurFactor() {
            return capturedBlurFactor;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public int getDimColorResourceId(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            return R.color.widgetList_dim_color;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getDimFactor(Resources resources, BackgroundUtils backgroundUtils) {
            k.m(resources, "res");
            k.m(backgroundUtils, "backgroundUtils");
            if (!BackgroundUtils.DefaultImpls.useDimForBlur$default(backgroundUtils, null, 1, null) && backgroundUtils.isCurveEffectNeeded()) {
                return 0.0f;
            }
            int integer = resources.getInteger(R.integer.config_widgetListBgDarken);
            return integer / 100.0f;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public HoneyState getReapplyState() {
            return reapplyState;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public boolean getSupportWhiteBg() {
            return supportWhiteBg;
        }
    }

    public static final class Drag extends HomeScreen {
        public static final Drag INSTANCE = new Drag();
        private static final float capturedBlurFactor = 1.0f;
        private static final boolean needToUpdateDimColor = false;
        private static final boolean supportWhiteBg = false;

        private Drag() {
            super(null, null, null, 7, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getBlurFactor(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            if (BackgroundUtils.DefaultImpls.useHomeUpBlurFactor$default(backgroundUtils, null, 1, null)) {
                return 0.5f * backgroundUtils.getHomeUpBlurFactor();
            }
            return 0.5f;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getCapturedBlurFactor() {
            return capturedBlurFactor;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public boolean getNeedToUpdateDimColor() {
            return needToUpdateDimColor;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public boolean getSupportWhiteBg() {
            return supportWhiteBg;
        }
    }

    public static final class Edit extends HomeScreen {
        public static final Edit INSTANCE;
        private static final float capturedBlurFactor;
        private static final Edit reapplyState;
        private static final boolean supportWhiteBg = false;

        static {
            Edit edit = new Edit();
            INSTANCE = edit;
            reapplyState = edit;
            capturedBlurFactor = 1.0f;
        }

        private Edit() {
            super(null, null, null, 7, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getBlurFactor(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            if (!backgroundUtils.getSupportCapturedBlur() || !BackgroundUtils.DefaultImpls.useHomeUpBlurFactor$default(backgroundUtils, null, 1, null)) {
                return super.getBlurFactor(backgroundUtils);
            }
            return getCapturedBlurFactor() * backgroundUtils.getHomeUpBlurFactor();
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getCapturedBlurFactor() {
            return capturedBlurFactor;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getDimFactor(Resources resources, BackgroundUtils backgroundUtils) {
            int integer;
            k.m(resources, "res");
            k.m(backgroundUtils, "backgroundUtils");
            if (BackgroundUtils.DefaultImpls.useDimForBlur$default(backgroundUtils, null, 1, null)) {
                integer = resources.getInteger(R.integer.config_PageEditBgDarken);
            } else {
                if (backgroundUtils.getSupportCapturedBlur()) {
                    return 0.0f;
                }
                integer = backgroundUtils.isDimOnly() ? resources.getInteger(R.integer.config_PageEditBgDarkenDimOnly) : resources.getInteger(R.integer.config_PageEditBgDarken);
            }
            return integer / 100.0f;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public boolean getSupportWhiteBg() {
            return supportWhiteBg;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public Edit getReapplyState() {
            return reapplyState;
        }
    }

    public static final class EditStackWidgetList extends HomeScreen implements WidgetListMode {
        public static final EditStackWidgetList INSTANCE;
        private static final float capturedBlurFactor;
        private static final HoneyState reapplyState;
        private static final boolean supportWhiteBg = false;

        static {
            EditStackWidgetList editStackWidgetList = new EditStackWidgetList();
            INSTANCE = editStackWidgetList;
            reapplyState = editStackWidgetList;
            capturedBlurFactor = 1.0f;
        }

        private EditStackWidgetList() {
            super(null, StackedWidgetEdit.INSTANCE, null, 5, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getBlurFactor(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            if (BackgroundUtils.DefaultImpls.useHomeUpBlurFactor$default(backgroundUtils, null, 1, null)) {
                return backgroundUtils.getHomeUpBlurFactor();
            }
            return 1.0f;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getCapturedBlurFactor() {
            return capturedBlurFactor;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public int getDimColorResourceId(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            return R.color.widgetList_dim_color;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getDimFactor(Resources resources, BackgroundUtils backgroundUtils) {
            k.m(resources, "res");
            k.m(backgroundUtils, "backgroundUtils");
            if (!BackgroundUtils.DefaultImpls.useDimForBlur$default(backgroundUtils, null, 1, null) && backgroundUtils.isCurveEffectNeeded()) {
                return 0.0f;
            }
            int integer = resources.getInteger(R.integer.config_widgetListBgDarken);
            return integer / 100.0f;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public HoneyState getReapplyState() {
            return reapplyState;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public boolean getSupportWhiteBg() {
            return supportWhiteBg;
        }
    }

    public static final class FolderSelect extends HomeScreen implements SelectMode, FolderMode {
        public static final FolderSelect INSTANCE;
        private static final float capturedBlurFactor;
        private static final FolderSelect reapplyState;
        private static final boolean supportWhiteBg = false;

        static {
            FolderSelect folderSelect = new FolderSelect();
            INSTANCE = folderSelect;
            reapplyState = folderSelect;
            capturedBlurFactor = 1.0f;
        }

        private FolderSelect() {
            super(null, OpenFolder.INSTANCE, null, 5, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getBlurFactor(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            if (backgroundUtils.useHomeUpBlurFactor(BackgroundUtils.CustomBlurSetting.FolderSetting)) {
                return backgroundUtils.getHomeUpBlurFactor();
            }
            return 1.0f;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getCapturedBlurFactor() {
            return capturedBlurFactor;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public int getDimColorResourceId(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            return R.color.folder_dim_color;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getDimFactor(Resources resources, BackgroundUtils backgroundUtils) {
            int integer;
            k.m(resources, "res");
            k.m(backgroundUtils, "backgroundUtils");
            if (backgroundUtils.useDimForBlur(BackgroundUtils.CustomBlurSetting.FolderSetting)) {
                integer = resources.getInteger(R.integer.config_homeFolderBgDarken);
            } else {
                if (backgroundUtils.isCurveEffectNeeded()) {
                    return 0.0f;
                }
                integer = backgroundUtils.isDimOnly() ? resources.getInteger(R.integer.config_folderBgDarkenDimOnly) : resources.getInteger(R.integer.config_homeFolderBgDarken);
            }
            return integer / 100.0f;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getMaxY(Resources resources, BackgroundUtils backgroundUtils) {
            k.m(resources, "res");
            k.m(backgroundUtils, "backgroundUtils");
            return resources.getInteger(R.integer.wallpaper_view_blur_folder_max_y);
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public boolean getSupportWhiteBg() {
            return supportWhiteBg;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public FolderSelect getReapplyState() {
            return reapplyState;
        }
    }

    public static final class Grid extends HomeScreen {
        public static final Grid INSTANCE;
        private static final float capturedBlurFactor;
        private static final Grid reapplyState;
        private static final boolean supportWhiteBg = false;

        static {
            Grid grid = new Grid();
            INSTANCE = grid;
            reapplyState = grid;
            capturedBlurFactor = 1.0f;
        }

        private Grid() {
            super(null, null, null, 7, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getBlurFactor(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            if (BackgroundUtils.DefaultImpls.useHomeUpBlurFactor$default(backgroundUtils, null, 1, null)) {
                return backgroundUtils.getHomeUpBlurFactor();
            }
            return 1.0f;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getCapturedBlurFactor() {
            return capturedBlurFactor;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getDimFactor(Resources resources, BackgroundUtils backgroundUtils) {
            k.m(resources, "res");
            k.m(backgroundUtils, "backgroundUtils");
            return (BackgroundUtils.DefaultImpls.useDimForBlur$default(backgroundUtils, null, 1, null) || backgroundUtils.isDimOnly()) ? resources.getInteger(R.integer.config_PageEditBgDarken) / 100.0f : super.getDimFactor(resources, backgroundUtils);
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public boolean getSupportWhiteBg() {
            return supportWhiteBg;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public Grid getReapplyState() {
            return reapplyState;
        }
    }

    public static final class Normal extends HomeScreen implements NormalMode {
        public static final Normal INSTANCE;
        private static final boolean needToUpdateDimColor = false;
        private static final Normal reapplyState;
        private static final Normal stateToBack;

        static {
            Normal normal = new Normal();
            INSTANCE = normal;
            stateToBack = normal;
            reapplyState = normal;
        }

        private Normal() {
            super(null, null, null, 7, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getMaxY(Resources resources, BackgroundUtils backgroundUtils) {
            k.m(resources, "res");
            k.m(backgroundUtils, "backgroundUtils");
            return resources.getInteger(R.integer.wallpaper_view_blur_normal_max_y);
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public boolean getNeedToUpdateDimColor() {
            return needToUpdateDimColor;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public Normal getReapplyState() {
            return reapplyState;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public Normal getStateToBack() {
            return stateToBack;
        }
    }

    public static final class OpenFolder extends HomeScreen implements OpenFolderMode, FolderMode {
        public static final OpenFolder INSTANCE;
        private static final float capturedBlurFactor;
        private static final OpenFolder reapplyState;
        private static final boolean supportWhiteBg = false;

        static {
            OpenFolder openFolder = new OpenFolder();
            INSTANCE = openFolder;
            reapplyState = openFolder;
            capturedBlurFactor = 1.0f;
        }

        private OpenFolder() {
            super(null, null, null, 7, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getBlurFactor(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            if (backgroundUtils.useHomeUpBlurFactor(BackgroundUtils.CustomBlurSetting.FolderSetting)) {
                return backgroundUtils.getHomeUpBlurFactor();
            }
            return 1.0f;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getCapturedBlurFactor() {
            return capturedBlurFactor;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public int getDimColorResourceId(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            return R.color.folder_dim_color;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getDimFactor(Resources resources, BackgroundUtils backgroundUtils) {
            int integer;
            k.m(resources, "res");
            k.m(backgroundUtils, "backgroundUtils");
            if (backgroundUtils.useDimForBlur(BackgroundUtils.CustomBlurSetting.FolderSetting)) {
                integer = resources.getInteger(R.integer.config_appsBgDarken);
            } else {
                if (backgroundUtils.isCurveEffectNeeded()) {
                    return 0.0f;
                }
                integer = backgroundUtils.isDimOnly() ? resources.getInteger(R.integer.config_folderBgDarkenDimOnly) : resources.getInteger(R.integer.config_homeFolderBgDarken);
            }
            return integer / 100.0f;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getMaxY(Resources resources, BackgroundUtils backgroundUtils) {
            k.m(resources, "res");
            k.m(backgroundUtils, "backgroundUtils");
            return getBlurFactor(backgroundUtils) * resources.getInteger(R.integer.wallpaper_view_blur_folder_max_y);
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public boolean getSupportWhiteBg() {
            return supportWhiteBg;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public OpenFolder getReapplyState() {
            return reapplyState;
        }
    }

    public static final class OpenPopupFolder extends HomeScreen implements OpenFolderMode, PopupFolderMode, FolderMode {
        public static final OpenPopupFolder INSTANCE = new OpenPopupFolder();

        private OpenPopupFolder() {
            super(null, null, null, 7, null);
        }
    }

    public static final class PopupFolderSelect extends HomeScreen implements SelectMode, PopupFolderMode, FolderMode {
        public static final PopupFolderSelect INSTANCE = new PopupFolderSelect();

        private PopupFolderSelect() {
            super(null, OpenPopupFolder.INSTANCE, null, 5, null);
        }
    }

    public static final class Select extends HomeScreen implements SelectMode {
        public static final Select INSTANCE;
        private static final Select reapplyState;

        static {
            Select select = new Select();
            INSTANCE = select;
            reapplyState = select;
        }

        private Select() {
            super(null, null, null, 7, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public Select getReapplyState() {
            return reapplyState;
        }
    }

    public static final class StackedWidgetEdit extends HomeScreen {
        public static final StackedWidgetEdit INSTANCE;
        private static final float capturedBlurFactor;
        private static final HoneyState reapplyState;
        private static final boolean supportWhiteBg = false;

        static {
            StackedWidgetEdit stackedWidgetEdit = new StackedWidgetEdit();
            INSTANCE = stackedWidgetEdit;
            capturedBlurFactor = 1.0f;
            reapplyState = stackedWidgetEdit;
        }

        private StackedWidgetEdit() {
            super(null, null, null, 7, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getBlurFactor(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            if (BackgroundUtils.DefaultImpls.useHomeUpBlurFactor$default(backgroundUtils, null, 1, null)) {
                return backgroundUtils.getHomeUpBlurFactor();
            }
            return 1.0f;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getCapturedBlurFactor() {
            return capturedBlurFactor;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public int getDimColorResourceId(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            return R.color.stacked_widget_edit_dim_color;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getDimFactor(Resources resources, BackgroundUtils backgroundUtils) {
            k.m(resources, "res");
            k.m(backgroundUtils, "backgroundUtils");
            if (!BackgroundUtils.DefaultImpls.useDimForBlur$default(backgroundUtils, null, 1, null) && backgroundUtils.isCurveEffectNeeded()) {
                return 0.0f;
            }
            int integer = resources.getInteger(R.integer.config_stackedWidgetEditBgDarken);
            return integer / 100.0f;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public HoneyState getReapplyState() {
            return reapplyState;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public boolean getSupportWhiteBg() {
            return supportWhiteBg;
        }
    }

    public static final class Transition extends HomeScreen implements SearchableMode {
        public static final Transition INSTANCE = new Transition();

        private Transition() {
            super(null, null, null, 7, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getMaxY(Resources resources, BackgroundUtils backgroundUtils) {
            k.m(resources, "res");
            k.m(backgroundUtils, "backgroundUtils");
            return RecentScreen.Normal.INSTANCE.getMaxY(resources, backgroundUtils);
        }
    }

    public static final class WidgetList extends HomeScreen implements WidgetListMode {
        public static final WidgetList INSTANCE;
        private static final float capturedBlurFactor;
        private static final HoneyState reapplyState;
        private static final boolean supportWhiteBg = false;

        static {
            WidgetList widgetList = new WidgetList();
            INSTANCE = widgetList;
            reapplyState = widgetList;
            capturedBlurFactor = 1.0f;
        }

        private WidgetList() {
            super(null, Edit.INSTANCE, null, 5, null);
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getBlurFactor(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            if (BackgroundUtils.DefaultImpls.useHomeUpBlurFactor$default(backgroundUtils, null, 1, null)) {
                return backgroundUtils.getHomeUpBlurFactor();
            }
            return 1.0f;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getCapturedBlurFactor() {
            return capturedBlurFactor;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public int getDimColorResourceId(BackgroundUtils backgroundUtils) {
            k.m(backgroundUtils, "backgroundUtils");
            return R.color.widgetList_dim_color;
        }

        @Override // com.honeyspace.sdk.HomeScreen, com.honeyspace.sdk.HoneyBackground
        public float getDimFactor(Resources resources, BackgroundUtils backgroundUtils) {
            k.m(resources, "res");
            k.m(backgroundUtils, "backgroundUtils");
            if (!BackgroundUtils.DefaultImpls.useDimForBlur$default(backgroundUtils, null, 1, null) && backgroundUtils.isCurveEffectNeeded()) {
                return 0.0f;
            }
            int integer = resources.getInteger(R.integer.config_widgetListBgDarken);
            return integer / 100.0f;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public HoneyState getReapplyState() {
            return reapplyState;
        }

        @Override // com.honeyspace.sdk.HomeScreen
        public boolean getSupportWhiteBg() {
            return supportWhiteBg;
        }
    }

    public /* synthetic */ HomeScreen(HoneyScreen.Name name, HoneyState honeyState, HoneyState honeyState2, f fVar) {
        this(name, honeyState, honeyState2);
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public float getBlurFactor(BackgroundUtils backgroundUtils) {
        k.m(backgroundUtils, "backgroundUtils");
        return 0.0f;
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public float getCapturedBlurFactor() {
        return this.capturedBlurFactor;
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public int getDimColor(BackgroundUtils backgroundUtils) {
        return HoneyState.DefaultImpls.getDimColor(this, backgroundUtils);
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public int getDimColorResourceId(BackgroundUtils backgroundUtils) {
        k.m(backgroundUtils, "backgroundUtils");
        return R.color.normal_dim_color;
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public float getDimFactor(Resources resources, BackgroundUtils backgroundUtils) {
        return HoneyState.DefaultImpls.getDimFactor(this, resources, backgroundUtils);
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public float getMaxY(Resources resources, BackgroundUtils backgroundUtils) {
        k.m(resources, "res");
        k.m(backgroundUtils, "backgroundUtils");
        return resources.getInteger(R.integer.wallpaper_view_blur_max_y);
    }

    public final HoneyScreen.Name getName() {
        return this.name;
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public boolean getNeedToUpdateDimColor() {
        return HoneyState.DefaultImpls.getNeedToUpdateDimColor(this);
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public boolean getNeedToUpdateProperty() {
        return HoneyState.DefaultImpls.getNeedToUpdateProperty(this);
    }

    public HoneyState getReapplyState() {
        return this.reapplyState;
    }

    @Override // com.honeyspace.sdk.HoneyState
    public HoneyScreen.Name getScreenName() {
        return this.name;
    }

    public HoneyState getStateToBack() {
        return this.stateToBack;
    }

    public boolean getSupportWhiteBg() {
        return this.supportWhiteBg;
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public boolean supportHomeUpBlur() {
        return HoneyState.DefaultImpls.supportHomeUpBlur(this);
    }

    @Override // com.honeyspace.sdk.HoneyBackground
    public boolean supportHomeUpDim() {
        return HoneyState.DefaultImpls.supportHomeUpDim(this);
    }

    private HomeScreen(HoneyScreen.Name name, HoneyState honeyState, HoneyState honeyState2) {
        this.name = name;
        this.stateToBack = honeyState;
        this.reapplyState = honeyState2;
        this.supportWhiteBg = true;
    }

    public /* synthetic */ HomeScreen(HoneyScreen.Name name, HoneyState honeyState, HoneyState honeyState2, int i6, f fVar) {
        this((i6 & 1) != 0 ? HoneyScreen.Name.HOME : name, (i6 & 2) != 0 ? Normal.INSTANCE : honeyState, (i6 & 4) != 0 ? Normal.INSTANCE : honeyState2, null);
    }
}
