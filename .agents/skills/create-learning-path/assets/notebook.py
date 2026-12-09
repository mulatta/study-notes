import marimo

__generated_with = "0.26.1"
app = marimo.App()


@app.cell
def _():
    import marimo as mo

    return (mo,)


@app.cell
def _(mo):
    mo.md(r"""
    # 마일스톤 제목

    이 노트북에서 할 연습을 적는다.
    """)
    return


@app.cell
def _(mo):
    data_dir = mo.notebook_dir().parent / "data"
    return (data_dir,)


if __name__ == "__main__":
    app.run()
