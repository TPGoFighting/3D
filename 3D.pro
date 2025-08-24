QT       += core gui opengl openglwidgets
QT += printsupport
QT += axcontainer
QT += opengl
LIBS += -lOpengl32
QT += statemachine
QT += network
QT += core network httpserver
INCLUDEPATH += $$PWD/QTHttpServer

QMAKE_CXXFLAGS += /arch:AVX2

RC_ICONS = ruler.ico
# TARGET = 3D_Measure

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

CONFIG += c++17
# You can make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0
QMAKE_PROJECT_DEPTH = 0
SOURCES += \
    component/contralwidget.cpp \
    component/datawidget.cpp \
    component/elementlistwidget.cpp \
    component/filemanagerwidget.cpp \
    component/logwidget.cpp \
    component/presetelemwidget.cpp \
    component/progressdialogs.cpp \
    component/reportwidget.cpp \
    component/toolaction.cpp \
    component/toolwidget.cpp \
    component/worker.cpp \
    constructor/angleconstructor.cpp \
    constructor/circleconstructor.cpp \
    constructor/coneconstructor.cpp \
    constructor/constructor.cpp \
    constructor/cylinderconstructor.cpp \
    constructor/distanceconstructor.cpp \
    constructor/lineconstructor.cpp \
    constructor/planeconstructor.cpp \
    constructor/pointcloudconstructor.cpp \
    constructor/pointconstructor.cpp \
    constructor/rectangleconstructor.cpp \
    constructor/sphereconstructor.cpp \
    geometry/centity.cpp \
    geometry/centitytypes.cpp \
    geometry/cobject.cpp \
    geometry/cpcs.cpp \
    geometry/cpcsnode.cpp \
    geometry/cshape.cpp \
    main.cpp \
    mainwindow.cpp \
    manager/centitymgr.cpp \
    manager/chosencentitymgr.cpp \
    manager/cobjectmgr.cpp \
    manager/cpcsmgr.cpp \
    manager/filemgr.cpp \
    manager/pointcloudlistmgr.cpp \
    pointfitting/fittingcircle.cpp \
    pointfitting/fittingcone.cpp \
    pointfitting/fittingcylinder.cpp \
    pointfitting/fittingline.cpp \
    pointfitting/fittingplane.cpp \
    pointfitting/fittingpoint.cpp \
    pointfitting/fittingsphere.cpp \
    pointfitting/setdatawidget.cpp \
    vtkwindow/clickhighlightstyle.cpp \
    vtkwindow/vtkpresetwidget.cpp \
    vtkwindow/vtkwidget.cpp \
    vtkwindow/vtkwindowreportwidget.cpp

HEADERS += \
    component/contralwidget.h \
    component/datawidget.h \
    component/elementlistwidget.h \
    component/filemanagerwidget.h \
    component/logwidget.h \
    component/presetelemwidget.h \
    component/progressdialogs.h \
    component/reportwidget.h \
    component/toolaction.h \
    component/toolwidget.h \
    component/worker.h \
    constructor/angleconstructor.h \
    constructor/circleconstructor.h \
    constructor/coneconstructor.h \
    constructor/constructor.h \
    constructor/cylinderconstructor.h \
    constructor/distanceconstructor.h \
    constructor/lineconstructor.h \
    constructor/planeconstructor.h \
    constructor/pointcloudconstructor.h \
    constructor/pointconstructor.h \
    constructor/rectangleconstructor.h \
    constructor/sphereconstructor.h \
    geometry/centity.h \
    geometry/centitytypes.h \
    geometry/cobject.h \
    geometry/cpcs.h \
    geometry/cpcsnode.h \
    geometry/cshape.h \
    geometry/globes.h \
    mainwindow.h \
    manager/centitymgr.h \
    manager/chosencentitymgr.h \
    manager/cobjectmgr.h \
    manager/cpcsmgr.h \
    manager/filemgr.h \
    manager/pointcloudlistmgr.h \
    pointfitting/fittingcircle.h \
    pointfitting/fittingcone.h \
    pointfitting/fittingcylinder.h \
    pointfitting/fittingline.h \
    pointfitting/fittingplane.h \
    pointfitting/fittingpoint.h \
    pointfitting/fittingsphere.h \
    pointfitting/setdatawidget.h \
    vtkwindow/clickhighlightstyle.h \
    vtkwindow/vtkpresetwidget.h \
    vtkwindow/vtkwidget.h \
    vtkwindow/vtkwindowreportwidget.h

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target

RESOURCES += \
    filemanagerwidget.qrc \
    graph.qrc \
    inifile.qrc \
    stylesheet.qrc \
    toolwidget.qrc


PCL_ROOT        =   $$quote(C:/Program Files/PCL 1.12.1)
3rdParty_Qhull  =   $$quote(C:/Program Files/PCL 1.12.1/3rdParty/Qhull)
3rdParty_FLANN  =   $$quote(C:/Program Files/PCL 1.12.1/3rdParty/FLANN)
3rdParty_Boost  =   $$quote(C:/Program Files/PCL 1.12.1/3rdParty/Boost)
3rdParty_Eigen  =   $$quote(C:/Program Files/PCL 1.12.1/3rdParty/Eigen)
3rdParty_VTK    =   $$quote(C:/Program Files/PCL 1.12.1/3rdParty/VTK)
OpenNI_ROOT     =   $$quote(C:/Program Files/PCL 1.12.1/3rdParty/OpenNI2)

# include($PWD/pcl_debug_full_msvc2022.pri)

INCLUDEPATH += \
    $$PCL_ROOT/include/pcl-1.12 \
    $$3rdParty_Qhull/include \
    $$3rdParty_FLANN/include \
    $$3rdParty_Boost/include/boost-1_78 \
    $$3rdParty_Eigen/eigen3 \
    $$3rdParty_VTK/include/vtk-9.4\
    $$OpenNI_ROOT/Include

# INCLUDEPATH += "C:\Program Files\Assimp-5.4.2\include"
INCLUDEPATH += "C:\Program Files\Autodesk\FBX\FBX SDK\2020.3.7\include"

INCLUDEPATH += "C:\Program Files\PCL 1.12.1\3rdParty\VTK\include\vtk-9.4"



LIBS+= \
    -L$$PCL_ROOT/lib \
    -L$$3rdParty_Qhull/lib \
    -L$$3rdParty_FLANN/lib \
    -L$$3rdParty_Boost/lib \
    -L$$3rdParty_Eigen/lib \
    -L$$3rdParty_VTK/lib \
    -L$$OpenNI_ROOT/Lib

LIBS += -lOpenNI2
# LIBS += -L"C:\Program Files\Assimp-5.4.2\lib"
LIBS += -L"C:\Program Files\Autodesk\FBX\FBX SDK\2020.3.7\lib\x64\debug" \
        -lalembic-md \
        -llibfbxsdk-md \
        -llibxml2-md \
        -lzlib-md
win32:CONFIG(release, debug|release): LIBS += \
    -lpcl_common \
    -lpcl_features \
    -lpcl_filters \
    -lpcl_io \
    -lpcl_io_ply \
    -lpcl_kdtree \
    -lpcl_keypoints \
    -lpcl_ml \
    -lpcl_octree \
    -lpcl_outofcore \
    -lpcl_people \
    -lpcl_recognition \
    -lpcl_registration \
    -lpcl_sample_consensus \
    -lpcl_search \
    -lpcl_segmentation \
    -lpcl_stereo \
    -lpcl_surface \
    -lpcl_tracking \
    -lpcl_visualization \

else:win32:CONFIG(debug, debug|release): LIBS += \
    -lpcl_commond \
    -lpcl_featuresd \
    -lpcl_filtersd \
    -lpcl_iod \
    -lpcl_io_plyd \
    -lpcl_kdtreed \
    -lpcl_keypointsd \
    -lpcl_mld \
    -lpcl_octreed \
    -lpcl_outofcored \
    -lpcl_peopled \
    -lpcl_recognitiond \
    -lpcl_registrationd \
    -lpcl_sample_consensusd \
    -lpcl_searchd \
    -lpcl_segmentationd \
    -lpcl_stereod \
    -lpcl_surfaced \
    -lpcl_trackingd \
    -lpcl_visualizationd \


CONFIG += debug_and_release
LIBS += -L"C:/Program Files/PCL 1.12.1/3rdParty/VTK/lib" \
        -lvtkChartsCore-9.4-gd\
        -lvtkCommonColor-9.4-gd\
        -lvtkCommonComputationalGeometry-9.4-gd\
        -lvtkCommonCore-9.4-gd\
        -lvtkCommonDataModel-9.4-gd\
        -lvtkCommonExecutionModel-9.4-gd\
        -lvtkCommonMath-9.4-gd\
        -lvtkCommonMisc-9.4-gd\
        -lvtkCommonSystem-9.4-gd\
        -lvtkCommonTransforms-9.4-gd\
        -lvtkDICOMParser-9.4-gd\
        -lvtkDomainsChemistry-9.4-gd\
        -lvtkDomainsChemistryOpenGL2-9.4-gd\
        -lvtkexodusII-9.4-gd\
        -lvtkexpat-9.4-gd\
        -lvtkFiltersAMR-9.4-gd\
        -lvtkFiltersCore-9.4-gd\
        -lvtkFiltersExtraction-9.4-gd\
        -lvtkFiltersFlowPaths-9.4-gd\
        -lvtkFiltersGeneral-9.4-gd\
        -lvtkFiltersGeneric-9.4-gd\
        -lvtkFiltersGeometry-9.4-gd\
        -lvtkFiltersHybrid-9.4-gd\
        -lvtkFiltersHyperTree-9.4-gd\
        -lvtkFiltersImaging-9.4-gd\
        -lvtkFiltersModeling-9.4-gd\
        -lvtkFiltersParallel-9.4-gd\
        -lvtkFiltersParallelImaging-9.4-gd\
        -lvtkFiltersProgrammable-9.4-gd\
        -lvtkFiltersSelection-9.4-gd\
        -lvtkFiltersSMP-9.4-gd\
        -lvtkFiltersSources-9.4-gd\
        -lvtkFiltersStatistics-9.4-gd\
        -lvtkFiltersTexture-9.4-gd\
        -lvtkFiltersVerdict-9.4-gd\
        -lvtkfreetype-9.4-gd\
        -lvtkGeovisCore-9.4-gd\
        -lvtkglad-9.4-gd\
        -lvtkgl2ps-9.4-gd\
        -lvtkGUISupportQt-9.4-gd\
        -lvtkGUISupportQtSQL-9.4-gd\
        -lvtkhdf5-9.4-gd\
        -lvtkhdf5_hl-9.4-gd\
        -lvtkImagingColor-9.4-gd\
        -lvtkImagingCore-9.4-gd\
        -lvtkImagingFourier-9.4-gd\
        -lvtkImagingGeneral-9.4-gd\
        -lvtkImagingHybrid-9.4-gd\
        -lvtkImagingMath-9.4-gd\
        -lvtkImagingMorphological-9.4-gd\
        -lvtkImagingSources-9.4-gd\
        -lvtkImagingStatistics-9.4-gd\
        -lvtkImagingStencil-9.4-gd\
        -lvtkInfovisCore-9.4-gd\
        -lvtkInfovisLayout-9.4-gd\
        -lvtkInteractionImage-9.4-gd\
        -lvtkInteractionStyle-9.4-gd\
        -lvtkInteractionWidgets-9.4-gd\
        -lvtkIOAMR-9.4-gd\
        -lvtkIOCore-9.4-gd\
        -lvtkIOEnSight-9.4-gd\
        -lvtkIOExodus-9.4-gd\
        -lvtkIOExport-9.4-gd\
        -lvtkIOGeometry-9.4-gd\
        -lvtkIOImage-9.4-gd\
        -lvtkIOImport-9.4-gd\
        -lvtkIOInfovis-9.4-gd\
        -lvtkIOLegacy-9.4-gd\
        -lvtkIOLSDyna-9.4-gd\
        -lvtkIOMINC-9.4-gd\
        -lvtkIOMovie-9.4-gd\
        -lvtkIONetCDF-9.4-gd\
        -lvtkIOParallel-9.4-gd\
        -lvtkIOParallelXML-9.4-gd\
        -lvtkIOPLY-9.4-gd\
        -lvtkIOSQL-9.4-gd\
        -lvtkIOVideo-9.4-gd\
        -lvtkIOXML-9.4-gd\
        -lvtkIOXMLParser-9.4-gd\
        -lvtkjpeg-9.4-gd\
        -lvtkjsoncpp-9.4-gd\
        -lvtklibxml2-9.4-gd\
        -lvtkmetaio-9.4-gd\
        -lvtknetcdf-9.4-gd\
        -lvtkogg-9.4-gd\
        -lvtkParallelCore-9.4-gd\
        -lvtkpng-9.4-gd\
        -lvtkpugixml-9.4-gd\
        -lvtkRenderingAnnotation-9.4-gd\
        -lvtkRenderingContext2D-9.4-gd\
        -lvtkRenderingContextOpenGL2-9.4-gd\
        -lvtkRenderingCore-9.4-gd\
        -lvtkRenderingFreeType-9.4-gd\
        -lvtkRenderingImage-9.4-gd\
        -lvtkRenderingLabel-9.4-gd\
        -lvtkRenderingLOD-9.4-gd\
        -lvtkRenderingOpenGL2-9.4-gd\
        -lvtkRenderingQt-9.4-gd\
        -lvtkRenderingVolume-9.4-gd\
        -lvtkRenderingVolumeOpenGL2-9.4-gd\
        -lvtksqlite-9.4-gd\
        -lvtksys-9.4-gd\
        -lvtktiff-9.4-gd\
        -lvtkverdict-9.4-gd\
        -lvtkViewsContext2D-9.4-gd\
        -lvtkViewsCore-9.4-gd\
        -lvtkViewsInfovis-9.4-gd\
        -lvtkViewsQt-9.4-gd\
        -lvtkzlib-9.4-gd
