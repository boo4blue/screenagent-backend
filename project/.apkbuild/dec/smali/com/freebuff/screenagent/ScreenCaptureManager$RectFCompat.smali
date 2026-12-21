.class final Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;
.super Ljava/lang/Object;
.source "ScreenCaptureManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/freebuff/screenagent/ScreenCaptureManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RectFCompat"
.end annotation


# instance fields
.field final bottom:F

.field final left:F

.field final right:F

.field final top:F


# direct methods
.method constructor <init>(FFFF)V
    .locals 0

    .line 269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 270
    iput p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;->left:F

    .line 271
    iput p2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;->top:F

    .line 272
    iput p3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;->right:F

    .line 273
    iput p4, p0, Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;->bottom:F

    .line 274
    return-void
.end method
