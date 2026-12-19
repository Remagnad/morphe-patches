.class public final Lcom/honeyspace/sdk/transition/ShellTransition$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/transition/ShellTransition;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/sdk/transition/ShellTransition$Companion;

.field public static final INVALID_POSITION:I = 0x0

.field public static final INVALID_TASK_ID:I = -0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/transition/ShellTransition$Companion;

    invoke-direct {v0}, Lcom/honeyspace/sdk/transition/ShellTransition$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/transition/ShellTransition$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/transition/ShellTransition$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
