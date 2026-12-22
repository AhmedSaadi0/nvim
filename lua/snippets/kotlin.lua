-- ~/.config/nvim/lua/snippets/kotlin.lua
-- Jetpack Compose + Kotlin Android snippets for LuaSnip
local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local c = ls.choice_node
local fmt = require("luasnip.extras.fmt").fmt

return {
	-- @Composable function
	s(
		"comp",
		fmt(
			[[
@Composable
fun {}({}) {{
    {}
}}
]],
			{ i(1, "MyComposable"), i(2, ""), i(3, "") }
		)
	),

	-- Composable with Modifier
	s(
		"compm",
		fmt(
			[[
@Composable
fun {}(
    modifier: Modifier = Modifier{}
) {{
    {}
}}
]],
			{ i(1, "MyComposable"), c(2, { t(""), t(".padding(16.dp)"), t(".fillMaxWidth()") }), i(3, "") }
		)
	),

	-- remember mutableStateOf
	s(
		"rms",
		fmt("var {} by remember {{ mutableStateOf({}) }}", { i(1, "state"), i(2, '""') })
	),

	-- rememberSaveable
	s(
		"rmss",
		fmt("var {} by rememberSaveable {{ mutableStateOf({}) }}", { i(1, "state"), i(2, '""') })
	),

	-- LaunchedEffect
	s(
		"lae",
		fmt(
			[[
LaunchedEffect({}) {{
    {}
}}
]],
			{ i(1, "key1"), i(2, "") }
		)
	),

	-- Column
	s(
		"col",
		fmt(
			[[
Column(
    modifier = Modifier{},
    verticalArrangement = Arrangement.{},
    horizontalAlignment = Alignment.{}
) {{
    {}
}}
]],
			{ i(1, ""), i(2, "Top"), i(3, "Start"), i(4, "") }
		)
	),

	-- Row
	s(
		"row",
		fmt(
			[[
Row(
    modifier = Modifier{},
    horizontalArrangement = Arrangement.{},
    verticalAlignment = Alignment.{}
) {{
    {}
}}
]],
			{ i(1, ""), i(2, "Start"), i(3, "Top"), i(4, "") }
		)
	),

	-- Box
	s(
		"box",
		fmt(
			[[
Box(
    modifier = Modifier{}
) {{
    {}
}}
]],
			{ i(1, ""), i(2, "") }
		)
	),

	-- Scaffold
	s(
		"scaffold",
		fmt(
			[[
Scaffold(
    modifier = Modifier{},
    topBar = {{ {} }}
) {{ paddingValues ->
    {}
}}
]],
			{ i(1, ""), i(2, "TopAppBar(title = { Text(\"\") })"), i(3, "") }
		)
	),

	-- ViewModel
	s(
		"vm",
		fmt(
			[[
class {}ViewModel @Inject constructor(
    private val repository: {}Repository
) : ViewModel() {{
    private val _uiState = MutableStateFlow({}UiState())
    val uiState: StateFlow<{}UiState> = _uiState.asStateFlow()

    {}
}}
]],
			{ i(1, "Main"), i(2, "Main"), i(3, "Main"), i(4, "Main"), i(5, "") }
		)
	),

	-- CollectAsStateWithLifecycle
	s(
		"collect",
		fmt("val {} by viewModel.{}UiState.collectAsStateWithLifecycle()", { i(1, "uiState"), i(2, "") })
	),

	-- preview annotation
	s(
		"preview",
		fmt(
			[[
@Preview(showBackground = true)
@Composable
fun {}Preview() {{
    {}Theme {{
        {}({})
    }}
}}
]],
			{ i(1, "MyComposable"), i(2, "App"), i(3, "MyComposable"), i(4, "") }
		)
	),

	-- Text composable
	s("ctext", fmt('Text(text = "{}", modifier = Modifier{})', { i(1, "Hello"), i(2, "") })),

	-- Button
	s(
		"cbutton",
		fmt(
			[[
Button(
    onClick = {{ {} }},
    modifier = Modifier{}
) {{
    Text("{}")
}}
]],
			{ i(1, ""), i(2, ""), i(3, "Click me") }
		)
	),

	-- LazyColumn
	s(
		"lazycol",
		fmt(
			[[
LazyColumn(
    modifier = Modifier{},
    contentPadding = PaddingValues({}),
    verticalArrangement = Arrangement.spacedBy({}.dp)
) {{
    items({}) {{ item ->
        {}
    }}
}}
]],
			{ i(1, ""), i(2, "16.dp"), i(3, "8"), i(4, "items"), i(5, "") }
		)
	),

	-- data class
	s("data", fmt("data class {}(\n    val {}: {}\n)", { i(1, "MyData"), i(2, "id"), i(3, "String") })),

	-- fun with coroutine scope
	s(
		"cscope",
		fmt(
			[[
viewModelScope.launch {{
    {}
}}
]],
			{ i(1, "") }
		)
	),
}
