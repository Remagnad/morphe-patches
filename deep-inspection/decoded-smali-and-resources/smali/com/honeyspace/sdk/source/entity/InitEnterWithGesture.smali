.class public final Lcom/honeyspace/sdk/source/entity/InitEnterWithGesture;
.super Lcom/honeyspace/sdk/source/entity/GestureEvent;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/sdk/source/entity/InitEnterWithGesture;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/source/entity/InitEnterWithGesture;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/entity/InitEnterWithGesture;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/InitEnterWithGesture;->INSTANCE:Lcom/honeyspace/sdk/source/entity/InitEnterWithGesture;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/sdk/source/entity/GestureEvent;-><init>(Lkotlin/jvm/internal/f;)V

    return-void
.end method
