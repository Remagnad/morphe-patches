.class public interface abstract Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable$Companion;,
        Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable$DefaultImpls;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable$Companion;

.field public static final STACKED_WIDGET_TYPE:I = 0x1

.field public static final WIDGET_TYPE:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable$Companion;->$$INSTANCE:Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable$Companion;

    sput-object v0, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;->Companion:Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable$Companion;

    return-void
.end method


# virtual methods
.method public abstract getContainerId()I
.end method

.method public abstract getDropTargetType()I
.end method

.method public abstract getView()Landroid/view/View;
.end method

.method public abstract isDropAcceptable()Z
.end method
