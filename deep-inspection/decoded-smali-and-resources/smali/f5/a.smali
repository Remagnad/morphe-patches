.class public final enum Lf5/a;
.super Ljava/lang/Enum;
.source "SourceFile"

# interfaces
.implements Ls4/IProtoLogGroup;


# static fields
.field public static final synthetic i:[Lf5/a;


# instance fields
.field public volatile e:Z

.field public final h:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 19

    new-instance v0, Lf5/a;

    const/4 v1, 0x0

    const-string v2, "WM_SHELL_INIT"

    const-string v3, "WindowManagerShell"

    const/4 v4, 0x1

    invoke-direct {v0, v1, v2, v3, v4}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v2, Lf5/a;

    const-string v5, "WM_SHELL_TASK_ORG"

    invoke-direct {v2, v4, v5, v3, v1}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v5, Lf5/a;

    const/4 v6, 0x2

    const-string v7, "WM_SHELL_TRANSITIONS"

    invoke-direct {v5, v6, v7, v3, v4}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v7, Lf5/a;

    const-string v8, "ShellRecents"

    const/4 v9, 0x3

    const-string v10, "WM_SHELL_RECENTS_TRANSITION"

    invoke-direct {v7, v9, v10, v8, v4}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v8, Lf5/a;

    const/4 v10, 0x4

    const-string v11, "WM_SHELL_DRAG_AND_DROP"

    invoke-direct {v8, v10, v11, v3, v4}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v11, Lf5/a;

    const-string v12, "ShellStartingWindow"

    const/4 v13, 0x5

    const-string v14, "WM_SHELL_STARTING_WINDOW"

    invoke-direct {v11, v13, v14, v12, v1}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v12, Lf5/a;

    const-string v14, "ShellBackPreview"

    const/4 v15, 0x6

    const-string v13, "WM_SHELL_BACK_PREVIEW"

    invoke-direct {v12, v15, v13, v14, v4}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v13, Lf5/a;

    const/4 v14, 0x7

    const-string v15, "WM_SHELL_RECENT_TASKS"

    invoke-direct {v13, v14, v15, v3, v1}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v15, Lf5/a;

    const/16 v14, 0x8

    const-string v10, "WM_SHELL_PICTURE_IN_PICTURE"

    invoke-direct {v15, v14, v10, v3, v4}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v10, Lf5/a;

    const-string v14, "ShellSplitScreen"

    const/16 v9, 0x9

    const-string v6, "WM_SHELL_SPLIT_SCREEN"

    invoke-direct {v10, v9, v6, v14, v4}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v6, Lf5/a;

    const/16 v14, 0xa

    const-string v9, "WM_SHELL_SYSUI_EVENTS"

    invoke-direct {v6, v14, v9, v3, v1}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v9, Lf5/a;

    const/16 v14, 0xb

    const-string v4, "WM_SHELL_DESKTOP_MODE"

    invoke-direct {v9, v14, v4, v3, v1}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v4, Lf5/a;

    const/16 v14, 0xc

    move-object/from16 v16, v9

    const-string v9, "WM_SHELL_FLOATING_APPS"

    invoke-direct {v4, v14, v9, v3, v1}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v9, Lf5/a;

    const/16 v14, 0xd

    move-object/from16 v17, v4

    const-string v4, "WM_SHELL_FOLDABLE"

    invoke-direct {v9, v14, v4, v3, v1}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    new-instance v3, Lf5/a;

    const-string v4, "WindowManagerShellProtoLogTest"

    const/16 v14, 0xe

    move-object/from16 v18, v9

    const-string v9, "TEST_GROUP"

    invoke-direct {v3, v14, v9, v4, v1}, Lf5/a;-><init>(ILjava/lang/String;Ljava/lang/String;Z)V

    const/16 v4, 0xf

    new-array v4, v4, [Lf5/a;

    aput-object v0, v4, v1

    const/4 v0, 0x1

    aput-object v2, v4, v0

    const/4 v0, 0x2

    aput-object v5, v4, v0

    const/4 v0, 0x3

    aput-object v7, v4, v0

    const/4 v0, 0x4

    aput-object v8, v4, v0

    const/4 v0, 0x5

    aput-object v11, v4, v0

    const/4 v0, 0x6

    aput-object v12, v4, v0

    const/4 v0, 0x7

    aput-object v13, v4, v0

    const/16 v0, 0x8

    aput-object v15, v4, v0

    const/16 v0, 0x9

    aput-object v10, v4, v0

    const/16 v0, 0xa

    aput-object v6, v4, v0

    const/16 v0, 0xb

    aput-object v16, v4, v0

    const/16 v0, 0xc

    aput-object v17, v4, v0

    const/16 v0, 0xd

    aput-object v18, v4, v0

    aput-object v3, v4, v14

    sput-object v4, Lf5/a;->i:[Lf5/a;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p2, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-boolean p4, p0, Lf5/a;->e:Z

    iput-object p3, p0, Lf5/a;->h:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lf5/a;
    .locals 1

    const-class v0, Lf5/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lf5/a;

    return-object p0
.end method

.method public static values()[Lf5/a;
    .locals 1

    sget-object v0, Lf5/a;->i:[Lf5/a;

    invoke-virtual {v0}, [Lf5/a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lf5/a;

    return-object v0
.end method
