.class public interface abstract Lcom/honeyspace/sdk/transition/ShellTransition;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/transition/ShellTransition$Companion;,
        Lcom/honeyspace/sdk/transition/ShellTransition$Info;,
        Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;,
        Lcom/honeyspace/sdk/transition/ShellTransition$Type;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/sdk/transition/ShellTransition$Companion;

.field public static final INVALID_POSITION:I = 0x0

.field public static final INVALID_TASK_ID:I = -0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/transition/ShellTransition$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/transition/ShellTransition$Companion;

    sput-object v0, Lcom/honeyspace/sdk/transition/ShellTransition;->Companion:Lcom/honeyspace/sdk/transition/ShellTransition$Companion;

    return-void
.end method
