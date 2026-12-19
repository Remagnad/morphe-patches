.class public final Lcom/honeyspace/sdk/source/entity/StackedWidgetItem$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/StackedWidgetItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/honeyspace/sdk/source/entity/StackedWidgetItem$Companion;

.field public static final STACKED_WIDGET_AUTO_ROTATION_OFF:I = 0x0

.field public static final STACKED_WIDGET_AUTO_ROTATION_ON:I = 0x1

.field public static final STACKED_WIDGET_MAX_ITEM_COUNT:I = 0x7


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/sdk/source/entity/StackedWidgetItem$Companion;

    invoke-direct {v0}, Lcom/honeyspace/sdk/source/entity/StackedWidgetItem$Companion;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/source/entity/StackedWidgetItem$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/entity/StackedWidgetItem$Companion;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
