package com.honeyspace.ui.common.drag;

import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public abstract class DropTarget {

    public static final class AppsDragGuide extends DropTarget {
        public static final AppsDragGuide INSTANCE = new AppsDragGuide();

        private AppsDragGuide() {
            super(null);
        }
    }

    public static final class AppsFolder extends DropTarget {
        public static final AppsFolder INSTANCE = new AppsFolder();

        private AppsFolder() {
            super(null);
        }
    }

    public static final class AppsList extends DropTarget {
        public static final AppsList INSTANCE = new AppsList();

        private AppsList() {
            super(null);
        }
    }

    public static final class HomeFolder extends DropTarget {
        public static final HomeFolder INSTANCE = new HomeFolder();

        private HomeFolder() {
            super(null);
        }
    }

    public static final class Hotseat extends DropTarget {
        public static final Hotseat INSTANCE = new Hotseat();

        private Hotseat() {
            super(null);
        }
    }

    public static final class StackedWidgetEdit extends DropTarget {
        public static final StackedWidgetEdit INSTANCE = new StackedWidgetEdit();

        private StackedWidgetEdit() {
            super(null);
        }
    }

    public static final class Workspace extends DropTarget {
        public static final Workspace INSTANCE = new Workspace();

        private Workspace() {
            super(null);
        }
    }

    private DropTarget() {
    }

    public /* synthetic */ DropTarget(f fVar) {
        this();
    }
}
