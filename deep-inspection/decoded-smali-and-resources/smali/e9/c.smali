.class public abstract Le9/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Z

.field public static final b:Z

.field public static final c:Z

.field public static final d:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    invoke-static {}, Lhi/a;->P()I

    move-result v0

    const v1, 0x24a54

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_0

    invoke-static {}, Lf9/o;->a()Z

    move-result v0

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    sput-boolean v0, Le9/c;->a:Z

    invoke-static {}, Lhi/a;->P()I

    move-result v0

    if-lt v0, v1, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    move v0, v3

    :goto_1
    sput-boolean v0, Le9/c;->b:Z

    invoke-static {}, Lhi/a;->P()I

    move-result v0

    if-lt v0, v1, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    move v0, v3

    :goto_2
    sput-boolean v0, Le9/c;->c:Z

    invoke-static {}, Lf9/o;->a()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lf9/o;->c:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    move v2, v3

    :goto_3
    sput-boolean v2, Le9/c;->d:Z

    return-void
.end method
