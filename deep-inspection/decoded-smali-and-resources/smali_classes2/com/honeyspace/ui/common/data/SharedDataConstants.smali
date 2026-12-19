.class public final Lcom/honeyspace/ui/common/data/SharedDataConstants;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/data/SharedDataConstants$Companion;
    }
.end annotation


# static fields
.field public static final APPLY_CLEAN_UP_EVENT:I = 0x2

.field public static final CANCEL_CLEAN_UP_EVENT:I = 0x1

.field public static final CANCEL_GRID_CHANGE:Ljava/lang/String; = "cancel"

.field public static final CURRENT_STACKED_WIDGET_ID:Ljava/lang/String; = "widgetId"

.field public static final Companion:Lcom/honeyspace/ui/common/data/SharedDataConstants$Companion;

.field public static final EXIT_CLEAN_UP_EVENT:I = 0x3

.field public static final GRID_SEPARATOR:Ljava/lang/String; = "x"

.field public static final HORIZONTALLY_SCROLLABLE:I = 0x2

.field public static final HOTSEAT_APP_PACKAGES:Ljava/lang/String; = "hotseatPackages"

.field public static final OPEN_FOLDER_TYPE:Ljava/lang/String; = "open_folder_type"

.field public static final SAVE_GRID_CHANGE:Ljava/lang/String; = "save"

.field public static final STACKED_WIDGET_CHILDREN_COMPONENT_KEY:Ljava/lang/String; = "childrenComponent"

.field public static final STACKED_WIDGET_COMPONENT_KEY:Ljava/lang/String; = "component"

.field public static final STACKED_WIDGET_LABEL_KEY:Ljava/lang/String; = "label"

.field public static final START_CLEAN_UP_EVENT:I = 0x0

.field public static final TASKBAR_HIDE:I = 0x0

.field public static final TASKBAR_SHOW:I = 0x1

.field public static final VERTICALLY_SCROLLABLE:I = 0x1

.field public static final WORKSPACE_CURRENT_GRID_KEY:Ljava/lang/String; = "workspaceCurrentGrid"

.field public static final WORKSPACE_CURRENT_PAGE:Ljava/lang/String; = "workspaceCurrentPage"

.field public static final WORKSPACE_ICON_STYLE:Ljava/lang/String; = "GetWorkspaceIconStyle"

.field public static final WORKSPACE_IS_DISCOVER_PAGE_TOTALLY_SHOWN:Ljava/lang/String; = "IsDiscoverPageTotallyShown"

.field public static final WORKSPACE_IS_DISCOVER_PAGE_VISIBLE:Ljava/lang/String; = "IsDiscoverPageVisible"

.field public static final WORKSPACE_IS_MINUSONE_PAGE:Ljava/lang/String; = "IsMinusOnePage"

.field public static final WORKSPACE_NEXT_PAGE:Ljava/lang/String; = "workspacePageScrolling"

.field public static final WORKSPACE_SHARED_STATE:Ljava/lang/String; = "GetWorkspaceLayoutParameter"

.field public static final WORKSPACE_SIZE_KEY:Ljava/lang/String; = "workspaceSize"


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/data/SharedDataConstants$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/data/SharedDataConstants$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/data/SharedDataConstants;->Companion:Lcom/honeyspace/ui/common/data/SharedDataConstants$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
