dependencies = [
  dependency('glib-2.0'),
  dependency('gobject-2.0'),
  dependency('gtk4'),
  dependency('libadwaita-1'),
  dependency('gio-2.0'),
  meson.get_compiler('c').find_library('m', required: false),
]

resources = gnome.compile_resources('vala-clicker-resources',
  '../data/vala-clicker.gresource.xml',
  source_dir: '../data',
)

sources = files(
  'main.vala',
  'window.vala',
  'progression.vala',
  'utils.vala',
)

executable('vala-clicker',
  sources + resources,
  dependencies: [
    dependency('gtk4'),
    dependency('libadwaita-1'),
    meson.get_compiler('c').find_library('m', required: false),
  ],
  install: true,
)

test_sources = [
  'progression.vala',
  'test_progression.vala',
  'utils.vala'
]

test_exe = executable('test-progression',
  test_sources,
  dependencies: [
    dependency('glib-2.0'),
    dependency('gobject-2.0'),
    meson.get_compiler('c').find_library('m', required: false),
  ]
)

test('progression-test', test_exe)
