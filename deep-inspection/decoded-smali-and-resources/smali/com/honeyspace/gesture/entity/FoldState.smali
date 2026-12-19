.class public final Lcom/honeyspace/gesture/entity/FoldState;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/entity/FoldState$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/gesture/entity/FoldState$Companion;

.field public static final FOLD_STATE_CLOSE:I = 0x0

.field public static final FOLD_STATE_HALF_OPEN:I = 0x2

.field public static final FOLD_STATE_OPEN:I = 0x3

.field public static final FOLD_STATE_TENT:I = 0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/entity/FoldState$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/entity/FoldState$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/entity/FoldState;->Companion:Lcom/honeyspace/gesture/entity/FoldState$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
