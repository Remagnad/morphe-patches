.class public interface abstract Lcom/honeyspace/sdk/source/entity/StackedWidgetItem;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/BaseItem;
.implements Lcom/honeyspace/sdk/source/entity/SpannableItem;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/entity/StackedWidgetItem$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/sdk/source/entity/StackedWidgetItem$Companion;

.field public static final STACKED_WIDGET_AUTO_ROTATION_OFF:I = 0x0

.field public static final STACKED_WIDGET_AUTO_ROTATION_ON:I = 0x1

.field public static final STACKED_WIDGET_MAX_ITEM_COUNT:I = 0x7


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/entity/StackedWidgetItem$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/entity/StackedWidgetItem$Companion;

    sput-object v0, Lcom/honeyspace/sdk/source/entity/StackedWidgetItem;->Companion:Lcom/honeyspace/sdk/source/entity/StackedWidgetItem$Companion;

    return-void
.end method


# virtual methods
.method public abstract getComponent()Ljava/lang/String;
.end method

.method public abstract getCurrentPage()I
.end method

.method public abstract getCurrentPageWidgetId()I
.end method

.method public abstract getRestored()I
.end method

.method public abstract setComponent(Ljava/lang/String;)V
.end method

.method public abstract setCurrentPage(I)V
.end method

.method public abstract setCurrentPageWidgetId(I)V
.end method
