.class public final Lcom/honeyspace/ui/common/reflection/AppWidgetHostViewReflection;
.super Lcom/honeyspace/common/reflection/AbstractBaseReflection;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/reflection/AppWidgetHostViewReflection;

.field public static final VIEW_MODE_CONTENT:I = 0x1

.field public static final VIEW_MODE_DEFAULT:I = 0x3

.field public static final VIEW_MODE_ERROR:I = 0x2

.field private static final VIEW_MODE_FIELD_NAME:Ljava/lang/String; = "mViewMode"

.field public static final VIEW_MODE_NOINIT:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/reflection/AppWidgetHostViewReflection;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/reflection/AppWidgetHostViewReflection;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/reflection/AppWidgetHostViewReflection;->INSTANCE:Lcom/honeyspace/ui/common/reflection/AppWidgetHostViewReflection;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;-><init>()V

    return-void
.end method


# virtual methods
.method public getBaseClassName()Ljava/lang/String;
    .locals 0

    const-string p0, "android.appwidget.AppWidgetHostView"

    return-object p0
.end method

.method public final getRemoteViewMode(Landroid/appwidget/AppWidgetHostView;)I
    .locals 1

    const-string v0, "appWidgetHostView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mViewMode"

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/common/reflection/AbstractBaseReflection;->getNormalValue(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method
