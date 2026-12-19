.class public final Lcn/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcn/j;


# instance fields
.field public final a:Lcn/j;

.field public final b:Z

.field public final c:Lum/c;


# direct methods
.method public constructor <init>(Lcn/j;ZLum/c;)V
    .locals 1

    const-string v0, "sequence"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "predicate"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/g;->a:Lcn/j;

    iput-boolean p2, p0, Lcn/g;->b:Z

    iput-object p3, p0, Lcn/g;->c:Lum/c;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 1

    new-instance v0, Lcn/f;

    invoke-direct {v0, p0}, Lcn/f;-><init>(Lcn/g;)V

    return-object v0
.end method
