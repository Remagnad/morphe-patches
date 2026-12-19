.class public final Lk4/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lk4/h0;


# static fields
.field public static final e:Lk4/u;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lk4/u;

    invoke-direct {v0}, Lk4/u;-><init>()V

    sput-object v0, Lk4/u;->e:Lk4/u;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final c(Ll4/b;F)Ljava/lang/Object;
    .locals 0

    invoke-static {p1, p2}, Lk4/o;->b(Ll4/b;F)Landroid/graphics/PointF;

    move-result-object p0

    return-object p0
.end method
