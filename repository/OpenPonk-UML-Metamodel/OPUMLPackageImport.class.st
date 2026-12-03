"
A PackageImport is a Relationship that imports all the non-private members of a Package into the Namespace owning the PackageImport, so that those Elements may be referred to by their unqualified names in the importingNamespace.
"
Class {
	#name : 'OPUMLPackageImport',
	#superclass : 'OPUMLElement',
	#instVars : [
		'importedPackage',
		'importingNamespace',
		'visibility'
	],
	#category : 'OpenPonk-UML-Metamodel-CommonStructure',
	#package : 'OpenPonk-UML-Metamodel',
	#tag : 'CommonStructure'
}

{ #category : 'accessing' }
OPUMLPackageImport >> importedPackage [
	"Specifies the Package whose members are imported into a Namespace."
	^ importedPackage
]

{ #category : 'accessing' }
OPUMLPackageImport >> importedPackage: aPackage [
	"Specifies the Package whose members are imported into a Namespace."
	importedPackage := aPackage
]

{ #category : 'accessing' }
OPUMLPackageImport >> importingNamespace [
	"Specifies the Namespace that imports the members from a Package."
	^ importingNamespace
]

{ #category : 'accessing' }
OPUMLPackageImport >> importingNamespace: aNamespace [
	"Specifies the Namespace that imports the members from a Package."
	| anOldImportingNamespace |
	anOldImportingNamespace := importingNamespace.
	importingNamespace := aNamespace.
	(OPUMLToOneLink on: self identity slot: #importingNamespace:)
		oppositeToMany: #packageImports;
		updateFrom: anOldImportingNamespace to: importingNamespace
]

{ #category : 'initialization' }
OPUMLPackageImport >> initializeDirectGeneralizations [
	directGeneralizations := {
		sharedGeneralizations at: #DirectedRelationship.
	}
]

{ #category : 'initialization' }
OPUMLPackageImport >> initializeSharedGeneralizations [
	sharedGeneralizations at: #Relationship put: (OPUMLRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #DirectedRelationship put: (OPUMLDirectedRelationship newOnShared: sharedGeneralizations).
	sharedGeneralizations at: #PackageImport put: self.
]

{ #category : 'accessing - Relationship' }
OPUMLPackageImport >> relatedElements [
	"Specifies the elements related by the Relationship."
	| collectedElements |
	self == self identity ifFalse: [ ^ self identity relatedElements ].
	collectedElements := OrderedCollection new.
	self importedPackage ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	self importingNamespace ifNotNil: [ :eachElement | collectedElements addIfNotPresent: eachElement ].
	^ collectedElements asArray
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLPackageImport >> sources [
	"Specifies the source Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity sources ].
	^ self importingNamespace ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing - DirectedRelationship' }
OPUMLPackageImport >> targets [
	"Specifies the target Element(s) of the DirectedRelationship."
	self == self identity ifFalse: [ ^ self identity targets ].
	^ self importedPackage ifNil: [ #(  ) ] ifNotNil: [ :eachElement | { eachElement } ]
]

{ #category : 'accessing' }
OPUMLPackageImport >> visibility [
	"Specifies the visibility of the imported PackageableElements within the importingNamespace, i.e., whether imported Elements will in turn be visible to other Namespaces. If the PackageImport is public, the imported Elements will be visible outside the importingNamespace, while, if the PackageImport is private, they will not."
	^ visibility ifNil: [ visibility := OPUMLVisibilityKind new public ]
]

{ #category : 'accessing' }
OPUMLPackageImport >> visibility: aVisibilityKind [
	"Specifies the visibility of the imported PackageableElements within the importingNamespace, i.e., whether imported Elements will in turn be visible to other Namespaces. If the PackageImport is public, the imported Elements will be visible outside the importingNamespace, while, if the PackageImport is private, they will not."
	visibility := aVisibilityKind
]
